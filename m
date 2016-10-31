From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groovy: no easily conflicting files in top-level (#19872)
Date: Mon, 31 Oct 2016 09:55:42 +0000
Message-ID: <19984.rc85709305@nixpkgs.nixlore.dev>
In-Reply-To: <19984.rc85703648@nixpkgs.nixlore.dev>
References: <19984@nixpkgs.nixlore.dev> <19984.rc85703648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19984#discussion_r85709305
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/groovy/default.nix b/pkgs/development/interpreters/groovy/default.nix
> @@ -15,8 +15,10 @@ stdenv.mkDerivation rec {
>  
>    installPhase = ''
>      mkdir -p $out
> +    mkdir -p $out/share/groovy

right, fixed.
