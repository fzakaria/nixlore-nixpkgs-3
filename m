From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.autoload: init
Date: Fri, 11 Sep 2020 06:19:30 +0000
Message-ID: <87981.rc486797693@nixpkgs.nixlore.dev>
In-Reply-To: <87981.patch.59e1c160302c@nixpkgs.nixlore.dev>
References: <87981@nixpkgs.nixlore.dev> <87981.patch.59e1c160302c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87981#discussion_r486797693
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/autoload.nix b/pkgs/applications/video/mpv/scripts/autoload.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "mpv-autoload";
> +  version = "2019-02-15";
> +  src = fetchurl {
> +    url = "https://raw.githubusercontent.com/mpv-player/mpv/e162bcb5a09b5ad514636684314e8e797ab2a47b/TOOLS/lua/autoload.lua";
> +    sha256 = "0fs04dzz7zcprprsmhnwzn6ma6x6v3jkyx8yyf0rdcna51ndrxbk";
> +  };

Now I noticed, you are extracting this from mpv's source. How about using mpv's version and perhaps even `mpv.src` to get the lua script? This should save you the trouble of dealing with updates to this derivation.
