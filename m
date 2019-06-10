From: "majewsky" <majewsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nixos-rebuild switch` spends too much time checking ACME certs
Date: Mon, 10 Jun 2019 16:50:34 +0000
Message-ID: <62958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62958
X-GitHub-Login: majewsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a NixOS server hosting websites on multiple domains. It provides nearly a dozen unique domains:

```
$ systemctl show acme-certificates.target | grep Wants | tr ' ' '\n' | wc -l         
11
```

I noticed that `sudo nixos-rebuild switch` is taking a rather long time on that server, and went to investigate. With no changes to the `configuration.nix` or the channels, it takes almost 20 seconds to do a no-op switch:

```
$ ( echo start; sudo nixos-rebuild switch 2>&1; echo done ) | while read LINE; do echo "$(date +%s.%N) $LINE"; done
1560184891.708082156 start
1560184892.703134201 building Nix...
1560184893.479601133 building the system configuration...
1560184899.042561931 updating GRUB 2 menu...
1560184899.173778641 activating the configuration...
1560184899.272107865 setting up /etc...
1560184899.786263303 reloading user units for stefan...
1560184899.902325272 setting up tmpfiles
1560184910.582049876 done
```

After some further digging, it turns out that a rather large amount of time (10 seconds) is spent in [this `systemctl start` invocation](https://github.com/NixOS/nixpkgs/blob/c58b5f6f4bc5ef11b2581e851aca63773a429db6/nixos/modules/system/activation/switch-to-configuration.pl#L438). In particular, what's taking a long time is

```
$ time sudo systemctl start acme-certificates.target
sudo systemctl start acme-certificates.target  0,01s user 0,02s system 0% cpu 10,227 total
```

This starts every `acme-$DOMAIN.service` unit (apparently one by one, without any parallelization, if the timing is any indication). This should be no big deal because no certificates need to be renewed most of the time, but simp_le, being a Python program, just takes about a second for anything because of the whole interpreter-startup and reading-code and compiling steps.

As a user, I would like `nixos-rebuild switch` to take less time to make the edit-rebuild-test loop more fluent. I can see two major venues:

1. Since a replacement for simp_le is being considered in #34941, I would like the replacement to be something that doesn't start an entire dynamic-language interpreter, so that `systemctl start acme-$DOMAIN.service` finishes in less than a second.

2. From the timings that I've seen, `systemctl start acme-certificates.target` appears to be starting its constituent units serially. Can we enable some parallelization here? (Or is it already parallelizing, but without it helping the overall runtime?)

## Technical details

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.48, NixOS, 19.03.172865.4fb3b869e21 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.172865.4fb3b869e21"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62958
