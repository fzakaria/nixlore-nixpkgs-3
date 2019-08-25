From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wev: init at 2019-08-11
Date: Sun, 25 Aug 2019 21:24:17 +0000
Message-ID: <67460.rc317415473@nixpkgs.nixlore.dev>
In-Reply-To: <67460.rc317414587@nixpkgs.nixlore.dev>
References: <67460@nixpkgs.nixlore.dev> <67460.rc317414587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67460#discussion_r317415473
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/wev/default.nix b/pkgs/tools/misc/wev/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, wayland, wayland-protocols, libxkbcommon
> +}:
> +
> +let
> +  version = "2019-08-11";
> +  commit = "47d17393473be152cf601272faf5704fff1c3f92";
> +in stdenv.mkDerivation {
> +  pname = "wev-unstable";

I have always assumed ``pname`` has been introducing for exactly this reason, to have a unique and stable package name. Sorry for confusion.
