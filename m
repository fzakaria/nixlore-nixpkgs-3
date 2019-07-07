From: "gazally" <gazally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd-confinement: Fix DynamicUser support
Date: Sun, 07 Jul 2019 15:41:40 +0000
Message-ID: <64405.c509009433@nixpkgs.nixlore.dev>
In-Reply-To: <64405@nixpkgs.nixlore.dev>
References: <64405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64405#issuecomment-509009433
X-GitHub-Login: gazally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased #63863 on this and enabled `confinement` with `mode = "chroot-only"`. I had to add yggdrasil's config file to `BindReadOnlyPaths`, and then got this error:

```
Jul 07 08:23:13 sockeye systemd[1]: Starting Yggdrasil Network Service...
Jul 07 08:23:13 sockeye systemd[8035]: yggdrasil.service: Failed to set up mount namespacing: No such file or directory
Jul 07 08:23:13 sockeye systemd[8035]: yggdrasil.service: Failed at step NAMESPACE spawning /nix/store/xwbhik24q3f909mhygk7cyr9grnbxmas-unit-script-yggdrasil-pre-start: No such file or directory
Jul 07 08:23:13 sockeye systemd[1]: yggdrasil.service: Control process exited, code=exited status=226
Jul 07 08:23:13 sockeye systemd[1]: yggdrasil.service: Failed with result 'exit-code'.
Jul 07 08:23:13 sockeye systemd[1]: Failed to start Yggdrasil Network Service.
```
Here's [the rebased branch](https://github.com/gazally/nixpkgs/tree/yggdrasil-64405) and the only configuration needed is `service.yggdrasil.enable = true` if you want to try it out.
