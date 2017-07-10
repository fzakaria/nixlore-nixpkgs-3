From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xst: init at 0.7.1
Date: Mon, 10 Jul 2017 22:47:58 +0000
Message-ID: <27289.rc126556159@nixpkgs.nixlore.dev>
In-Reply-To: <27289.rc126547067@nixpkgs.nixlore.dev>
References: <27289@nixpkgs.nixlore.dev> <27289.rc126547067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27289#discussion_r126556159
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/st/xst.nix b/pkgs/applications/misc/st/xst.nix
> @@ -0,0 +1,34 @@
> [...]
> +, patches ? [], extraLibs ? []}:
> +
> +with stdenv.lib;
> +
> +let
> +  version = "0.7.1";
> +  name = "xst-${version}";
> +  patches' = if patches == null then [] else patches;

Actually, I'm not really sure what `?` operator does, even after reading the nix manual. Are you saying that `patches ? []` is effectively the same as this `if` statement? Because I was just copying what they did in the `default.nix` file in this directory.

(Though I've been using nixos as a user for a few years, I've never learned nix lang that much and still very new to it. 😕)
