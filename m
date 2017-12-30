From: "vidbina" <vidbina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitscope: init at 2017-12-28
Date: Sat, 30 Dec 2017 16:17:48 +0000
Message-ID: <33148.rc159124752@nixpkgs.nixlore.dev>
In-Reply-To: <33148.rc159124181@nixpkgs.nixlore.dev>
References: <33148@nixpkgs.nixlore.dev> <33148.rc159124181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33148#discussion_r159124752
X-GitHub-Login: vidbina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/bitscope/common.nix b/pkgs/applications/science/electronics/bitscope/common.nix
> @@ -0,0 +1,67 @@
> [...]
> +    inherit (attrs) version src;
> +
> +    name = "${toolName}-${version}";
> +
> +    meta = with stdenv.lib; {
> +      homepage = http://bitscope.com/software/;
> +      license = licenses.unfree;
> +      platforms = [ "i686-linux" "x86_64-linux" ];

A few minutes after the push it dawned upon me that I had those obsolete `stdenv.system` checks in there. They're gone now. :wink:
