From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firewall improvements/suggestions/discussion
Date: Wed, 18 Jan 2017 16:01:02 +0000
Message-ID: <21974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21974
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I'd like to get some feedback on the following suggestions - thanks :)

# Suggestion: Use allowPing for both IPv4 and IPv6

```
networking.firewall.allowPing = mkOption {
  type = types.bool;
  default = true;
  description =
    ''
      Whether to respond to incoming ICMPv4 echo requests
      ("pings").  ICMPv6 pings are always allowed because the
      larger address space of IPv6 makes network scanning much
      less effective.
    '';
};
```

Even without considering the scanning I would suggest we use this option for
IPv6 as well or rename it to something like
`networking.firewall.allowIPv4Ping`.

Regarding the scanning of the larger address space of IPv6: This isn't
necessarily true since one can do way better than just brute-forcing a /64
subnet (e.g. via DNS, patterns in the interface identifiers). Some references:
- http://www.internetsociety.org/deploy360/blog/2015/02/ipv6-security-myth-4-ipv6-networks-are-too-big-to-scan/
- https://tools.ietf.org/html/rfc7707#section-6
- https://media.ccc.de/v/33c3-8061-you_can_-j_reject_but_you_can_not_hide_global_scanning_of_the_ipv6_internet

# Suggestion: Use -w (wait for the xtables lock) everywhere

```
helpers =
  ''
    # Helper command to manipulate both the IPv4 and IPv6 tables.
    ip46tables() {
      iptables -w "$@"
      ${optionalString config.networking.enableIPv6 ''
        ip6tables -w "$@"
      ''}
    }
  '';
```

This covers most of the commands but there are `iptables` and `ip6tables`
commands in the module where that `-w` option is missing. And users probably
won't use that option as well (`additionalCommands`).

Not using that option could cause some problems (race conditions):
- https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=816087

# Suggestion: Properly reset the firewall

```
# Flush the old firewall rules.  !!! Ideally, updating the
# firewall would be atomic.  Apparently that's possible
# with iptables-restore.
ip46tables -D INPUT -j nixos-fw 2> /dev/null || true
for chain in nixos-fw nixos-fw-accept nixos-fw-log-refuse nixos-fw-refuse; do
  ip46tables -F "$chain" 2> /dev/null || true
  ip46tables -X "$chain" 2> /dev/null || true
done
```

This method keeps quite some state (e.g. policies, additional chains/tables)
which shouldn't be the case imho (this is a functional OS at least :).

Imho we should completely reset the firewall (also in the `firewall-stop`
script and deprecate `extraStopCommands`). This could be done atomically with
`iptables-restore` which could help us improving `firewall-reload` as well.

Currently `firewall-reload` uses an additional chain to drop all traffic while
reloading, but if the `firewall-start` script fails `firewall-stop` will be
called which by default results in accepting all traffic.

We could probably improve that situation by executing `iptables-save` before
calling the `firewall-start` script and restoring the firewall to the previous
state if the `firewall-start` script fails.

After that we could try to make the whole operation atomic (there are other
issues on this).

# ~~Issue/Inconsistency: Connection tracking helpers~~ (edit by @globin: FIXED in #22034 )

```
networking.firewall.connectionTrackingModules = mkOption {
  type = types.listOf types.str;
  default = [ "ftp" ];
  example = [ "ftp" "irc" "sane" "sip" "tftp" "amanda" "h323" "netbios_sn" "pptp" "snmp" ];
  description =
    ''
      List of connection-tracking helpers that are auto-loaded.
      The complete list of possible values is given in the example.

      As helpers can pose as a security risk, it is advised to
      set this to an empty list and disable the setting
      networking.firewall.autoLoadConntrackHelpers

      Loading of helpers is recommended to be done through the new
      CT target. More info:
      https://home.regit.org/netfilter-en/secure-use-of-helpers/
    '';
};

networking.firewall.autoLoadConntrackHelpers = mkOption {
  type = types.bool;
  default = true;
  description =
    ''
      Whether to auto-load connection-tracking helpers.
      See the description at networking.firewall.connectionTrackingModules

      (needs kernel 3.5+)
    '';
};
```

The description states that these helpers can pose a security risk and should
therefore not be used.

However the default value of `networking.firewall.connectionTrackingModules` is
`[ "ftp" ]` and `networking.firewall.autoLoadConntrackHelpers` is enabled by
default.

Do we need the `ftp` connection tracking helper for anything? If not I suggest
we use the following defaults:

```
networking.firewall.connectionTrackingModules = [ ];
networking.firewall.autoLoadConntrackHelpers = !kernelCanDisableHelpers;
```

Setting `networking.firewall.autoLoadConntrackHelpers = false` would be even
better imho but it seems like that could lead to some problems:

```
{ assertion = cfg.autoLoadConntrackHelpers || kernelCanDisableHelpers;
  message = "This kernel does not support disabling conntrack helpers"; }
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21974
