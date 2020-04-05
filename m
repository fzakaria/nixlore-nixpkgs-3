From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt5: 5.12.7 -> 5.14.2
Date: Sun, 05 Apr 2020 01:44:31 +0000
Message-ID: <84232.rc403627875@nixpkgs.nixlore.dev>
In-Reply-To: <84232.rc403618251@nixpkgs.nixlore.dev>
References: <84232@nixpkgs.nixlore.dev> <84232.rc403618251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84232#discussion_r403627875
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.14/default.nix b/pkgs/development/libraries/qt-5/5.14/default.nix
> @@ -0,0 +1,174 @@
> [...]
> +
> +  mirror = "https://download.qt.io";
> +  srcs = import ./srcs.nix { inherit fetchurl; inherit mirror; } // {
> +    # Community port of the now unmaintained upstream qtwebkit.
> +    qtwebkit = {
> +      src = fetchFromGitHub {
> +        owner = "annulen";
> +        repo = "webkit";

Thanks, I will change it. This is exactly why it's good that you had a look even though you don't have specific knowledge on the topic :slightly_smiling_face:
