From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: documentation angle bracket syntax
Date: Sun, 16 Aug 2020 11:02:34 +0000
Message-ID: <63033.rc471098592@nixpkgs.nixlore.dev>
In-Reply-To: <63033.patch.bd1373a0675b@nixpkgs.nixlore.dev>
References: <63033@nixpkgs.nixlore.dev> <63033.patch.bd1373a0675b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63033#discussion_r471098592
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/customizing-packages.xml b/nixos/doc/manual/configuration/customizing-packages.xml
> @@ -17,7 +17,10 @@
>   <warning>
>    <para>
>     Unfortunately, Nixpkgs currently lacks a way to query available
> -   configuration options.
> +   configuration options from command line. You can however go to

These are different options than the section is talking about.

You are describing NixOS module options but this is talking about package options (that is the attribute set you pass as `config` when creating `nixpkgs`, or through [`nixpkgs.config` NixOS option](https://nixos.org/nixos/options.html#nixpkgs.config). There still is not a way to query those as far as I am aware.

And for NixOS options, you can actually use `man configuration.nix` or `nixos-option` commands.
