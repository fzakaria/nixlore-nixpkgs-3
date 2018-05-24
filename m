From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: warn on missing `stateVersion`
Date: Thu, 24 May 2018 20:53:43 +0000
Message-ID: <39447.c391857326@nixpkgs.nixlore.dev>
In-Reply-To: <39447@nixpkgs.nixlore.dev>
References: <39447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39447#issuecomment-391857326
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The intent is that without stateVersion, you get the behaviour of the latest release, which presumably is not broken.

When doing release upgrades with nixos-rebuild, it is untrue that you get unbroken behavior without `stateVersion`.

To make warning more justified, we can do like this:
1. Each module exports whether it depends on `system.nixos.stateVersion`
```
system.nixos.dependsOnStateVersion = mkIf_isNotOverriden cfg.package [ "services.postgresql.enable" ];
```
(I don't think we can check whether `cfg.package` evaluation depends on `system.nixos.stateVersion`, but if it is overriden in user configuration, then user probably pins it to some concrete version, so he doesn't require setting `system.nixos.stateVersion`)
2. Here we check if `system.nixos.dependsOnStateVersion` is empty. If it is, then no warning - user is aware of all his stateful options or doesn't have stateful options enabled. Otherwise we display list of options that would case disruption on release upgrades and abort evaluation.
