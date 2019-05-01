From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pplatex- tex error pretty printer
Date: Wed, 01 May 2019 21:05:37 +0000
Message-ID: <60666.rc280216316@nixpkgs.nixlore.dev>
In-Reply-To: <60666.patch.53a6cabf33dd@nixpkgs.nixlore.dev>
References: <60666@nixpkgs.nixlore.dev> <60666.patch.53a6cabf33dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60666#discussion_r280216316
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/pplatex/default.nix b/pkgs/tools/typesetting/tex/pplatex/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    repo = "pplatex";
> +    rev = "25bf7e121178f1fee2452b4fa9961248a045a387";
> +    sha256 = "0xw7nvi2l15iyp9sm8vmmqghi54v99bcivqvx89f5v2gw0kw47k3";
> +  };
> +
> +  buildInputs =
> +  [
> +    pkgs.cmake

cmake and pkgconfig should be `nativeBuildInputs` instead of `buildInputs`.
