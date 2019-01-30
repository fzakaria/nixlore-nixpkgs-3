From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mautrix-telegram: init at 0.4.0.post1
Date: Wed, 30 Jan 2019 09:01:54 +0000
Message-ID: <54893.rc252165804@nixpkgs.nixlore.dev>
In-Reply-To: <54893.rc252035638@nixpkgs.nixlore.dev>
References: <54893@nixpkgs.nixlore.dev> <54893.rc252035638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54893#discussion_r252165804
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mautrix-telegram/default.nix b/pkgs/development/python-modules/mautrix-telegram/default.nix
> @@ -0,0 +1,51 @@
> +{ lib, stdenv, python3 }:
> +
> +let
> +
> +  localPython = python3.override {

> 
> 
> As you see in [tulir/mautrix-telegram@a258c59](https://github.com/tulir/mautrix-telegram/commit/a258c59ca3558ad91b1fee190c624763ca835d2f), their pinning of telethon is completely useless. Just apply that patch to make it work.

There must be other patches needed as it will not run with telethon 1.5:
```
ImportError: cannot import name 'UpdatePinnedMessageRequest' from 'telethon.tl.functions.channels'
```

https://github.com/tulir/mautrix-telegram/commit/8021fcc24cbf8c88d9bcb2601333863c9615bd4f but the patch will not apply on latest tag
