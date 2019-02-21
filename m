From: "hhm0" <hhm0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toybox: init at 0.8.0
Date: Thu, 21 Feb 2019 03:49:06 +0000
Message-ID: <55367.rc258771124@nixpkgs.nixlore.dev>
In-Reply-To: <55367.rc257533397@nixpkgs.nixlore.dev>
References: <55367@nixpkgs.nixlore.dev> <55367.rc257533397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55367#discussion_r258771124
X-GitHub-Login: hhm0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/toybox/default.nix b/pkgs/tools/misc/toybox/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "toybox-${version}";
> +  version = "0.8.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "landley";
> +    repo = "toybox";
> +    rev = "b11e1206b4193dd46b4c40c333175fceadd409df";

Got it :-). Used the next revision since the release version indentifies as 0.7.8 instead of 0.8.0; see landley/toybox#114.

If it's better to use the release commit, I can do that instead :-).
