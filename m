From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `disabledModules = [ "services/mail/rspamd.nix" ]` evaluation error
Date: Wed, 21 Feb 2018 20:27:48 +0000
Message-ID: <35286.c367460628@nixpkgs.nixlore.dev>
In-Reply-To: <35286@nixpkgs.nixlore.dev>
References: <35286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35286#issuecomment-367460628
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you run this with `--show-trace`? That can help with debugging what's depending on the removed options.

I get this, which indicates the rmfilter module depends on the rspamd options but those where removed by disabling the module.
```
error: attribute 'rspamd' missing, at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/services/mail/rmilter.nix:7:15
```

Disabling both should work.

```nix
{ config, lib, pkgs, ... }:

{
  disabledModules = [ "services/mail/rspamd.nix" "services/mail/rmilter.nix" ];
}
```
