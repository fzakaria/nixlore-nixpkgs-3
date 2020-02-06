From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-option: add `--nesting-limit` option to avoid infinite recursions
Date: Thu, 06 Feb 2020 21:24:30 +0000
Message-ID: <79360.c583117643@nixpkgs.nixlore.dev>
In-Reply-To: <79360@nixpkgs.nixlore.dev>
References: <79360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79360#issuecomment-583117643
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see two problems:

1. 3 is too low of a default nesting limit.  Here are some normal config options along with the first nesting limit at which they are fully visible:

```
4 supportedFeatures    in nix.buildMachines.*
4 groups               in security.sudo.extraRules.*
4 users                in security.sudo.extraRules.*
4 excluded_interfaces  in services.datadog-agent.networkCheck.instances.*
4 modules              in services.xserver.drivers.*
4 encrypted            in swapDevices.*
4 randomEncryption     in swapDevices.*
4 encrypted            in system.build.fileSystems.*
4 options              in system.build.fileSystems.*
5 keys                 in meta.maintainers.*
6 commands             in security.sudo.extraRules.*
6 resources            in services.matrix-synapse.listeners.*
```

`security.sudo.extraRules` in particular is really important not to hide by default.  The default nesting level would need to be 6 to allow `security.sudo.extraRules` to be visible.

I suspect setting the nesting limit to 6 wouldn't help with nixpkgs.pkgs though.  If a limit of 3 prints nixpkgs.pkgs once -- 10,000 packages -- then presumably a nesting limit of six would print 10,000^4 = 10 quadrillion packages.  I didn't actually verify this count because ...

2. This doesn't prevent recursion into nixpkgs.pkgs down attr-path paths.  With this change and with a nixpkgs.pkgs defined, `nixos-option -r` still gets lost in `nixpkgs.pkgs.beam.packages.erlang.beamPackages.beamPackages.beamPackages.beamPackages.beamPackages.beamPackages.beamPackages...`

 --

I also took a stab at better handling of nixpkgs.pkgs awhile back.  Some alternative approaches to consider:

* [Detecting repeated values such as fixpoints directly and printing them as "«repeated»", like the repl does](https://github.com/chkno/nixpkgs/commit/8b056228945917491148a1593e125a8a0da3ef37).  This had two problems.  One was that it sometimes hid small but important values:
```
 services.xserver.drivers = [ {
   driverName = "intel";
   modules = [ «derivation /nix/store/...-xf86-video-intel-2018-12-03.drv» ];
-  name = "intel";
+  name = «repeated»;
 } ];
```
This can be mitigated by [only doing this check for attrsets](https://github.com/chkno/nixpkgs/commit/5d03506531476b4a45558a585a5347e7ec1cb30f), and then it doesn't break anything.

The other problem is that it didn't actually catch all the fixedpoints.  Maybe more careful implementation of this feature could fix this, or maybe it couldn't.  (Can the repl printer do it?  If yes, then this could also, since it uses the same technique.)

* [Declining to print an attr set if it's too large](https://github.com/chkno/nixpkgs/commit/dd93cb0fe6b1d71331a6e6b199b46fcf02f62188).  This ends up only affecting three config values, which end up looking like this:
```
nixpkgs.pkgs = «set with 10856 attributes»;
services.hoogle.haskellPackages = «set with 14421 attributes»;
services.xserver.windowManager.xmonad.haskellPackages = «set with 14421 attributes»;
```
This actually worked pretty well.

--

I didn't pursue merging these because my attempt to use nixpkgs.pkgs ended in failure.  I found that

> NixOS and Nixpkgs are distributed together for consistency
>
> Note that using a distinct version of Nixpkgs with NixOS may be an unexpected source of problems. Use this option with care.

[in the NixOS manual](https://nixos.org/nixos/manual/options.html#opt-nixpkgs.pkgs) is true and understated -- I found no way to take a NixOS system that defines nixpkgs.pkgs across the 19.03 → 19.09 upgrade because of the `gnome3.corePackages` → `services.gnome3.core-shell.enable` rename combined with references to these package names in NixOS modules.

I figured that I'd just learned what everyone else already knew -- that `nixpkgs.pkgs` was a now-unworkable relic of a former era & was just waiting for some well-meaning maintainer to finally come along and remove it.  If I learned the wrong lesson here and there is some non-doomed use of `nixpkgs.pkgs` , then I agree that nixos-option should have good support for working with it.

--

If you end up continuing along this path, consider sticking `maxNestingLevel` in `Context` so it doesn't need to be explicitly plumbed through so many other functions ([like --large-set-threshold does](https://github.com/chkno/nixpkgs/commit/dd93cb0fe6b1d71331a6e6b199b46fcf02f62188).)
