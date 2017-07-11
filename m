From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xst: init at 0.7.1
Date: Tue, 11 Jul 2017 16:49:24 +0000
Message-ID: <27289.rc126746209@nixpkgs.nixlore.dev>
In-Reply-To: <27289.rc126547067@nixpkgs.nixlore.dev>
References: <27289@nixpkgs.nixlore.dev> <27289.rc126547067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27289#discussion_r126746209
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

Thanks for the examples! And yes, I agree that's much simpler. I think they just wanted a slightly simpler interface to customize st from configuration.nix. Updated PR.
