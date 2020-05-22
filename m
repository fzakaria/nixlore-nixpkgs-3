From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nottetris2: init at 2.0
Date: Fri, 22 May 2020 13:11:42 +0000
Message-ID: <87028.rc429236935@nixpkgs.nixlore.dev>
In-Reply-To: <87028.rc429201266@nixpkgs.nixlore.dev>
References: <87028@nixpkgs.nixlore.dev> <87028.rc429201266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87028#discussion_r429236935
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/nottetris2/default.nix b/pkgs/games/nottetris2/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +in
> +
> +stdenv.mkDerivation {
> +  inherit pname version;
> +
> +  src = fetchFromGitHub {
> +    owner = "Stabyourself";
> +    repo = pname;

The download on the website isn't versioned and doesn't contain a license, so I'd be in favor of sticking with GitHub.

We can also do the direct approach: @Stabyourself you're one of the people responsible for stabyourself.net, right? Can you maybe include a link there to your GitHub or clarify the situation?
