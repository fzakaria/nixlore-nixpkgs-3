From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.autoload: init
Date: Tue, 08 Sep 2020 19:12:53 +0000
Message-ID: <87981.rc485139385@nixpkgs.nixlore.dev>
In-Reply-To: <87981.patch.59e1c160302c@nixpkgs.nixlore.dev>
References: <87981@nixpkgs.nixlore.dev> <87981.patch.59e1c160302c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87981#discussion_r485139385
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/autoload.nix b/pkgs/applications/video/mpv/scripts/autoload.nix
> @@ -0,0 +1,35 @@
> [...]
> +  passthru.scriptName = "autoload.lua";
> +
> +  meta = {
> +    description = "This script automatically loads playlist entries before and after the the currently played file";
> +    homepage = "https://github.com/mpv-player/mpv/blob/master/TOOLS/lua/autoload.lua";
> +    maintainers = [ lib.maintainers.dawidsowa ];
> +    license = lib.licenses.gpl2Plus;
> +    longDescription = ''

I don't know if that's needed. Upstream already documents this inside the lua script, and `longDescription` should be a description, not a "how to use" instructions.
