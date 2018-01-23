From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] screenkey: init at 0.9
Date: Tue, 23 Jan 2018 16:42:26 +0000
Message-ID: <34167.rc163303834@nixpkgs.nixlore.dev>
In-Reply-To: <34167.rc163106513@nixpkgs.nixlore.dev>
References: <34167@nixpkgs.nixlore.dev> <34167.rc163106513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34167#discussion_r163303834
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/screenkey/default.nix b/pkgs/applications/video/screenkey/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +, pygtk
> +, libX11
> +, libXtst
> +}:
> +buildPythonApplication rec {
> +  name = "screenkey-0.9";
> +
> +  src = fetchFromGitHub {

Please do use `pname` and `version` since in long term `buildPython*` will likely get rid of `name`.
