From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/timezone: port to python
Date: Wed, 04 Dec 2019 00:11:34 +0000
Message-ID: <74858.rc353489673@nixpkgs.nixlore.dev>
In-Reply-To: <74858.patch.07be58088927@nixpkgs.nixlore.dev>
References: <74858@nixpkgs.nixlore.dev> <74858.patch.07be58088927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74858#discussion_r353489673
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -266,6 +266,7 @@ in
>    taskserver = handleTest ./taskserver.nix {};
>    telegraf = handleTest ./telegraf.nix {};
>    tiddlywiki = handleTest ./tiddlywiki.nix {};
> +  timezone = handleTest ./timezone.nix {};

This fails to run:
```
⇒  nix-build -A nixosTests.timezone                   
error: attempt to call something which is not a function but a set, at /home/flokli/dev/nixos/nixpkgs-gitlab/nixos/tests/all-tests.nix:18:20
```
