From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krunner-pass: init at version v1.3.0
Date: Mon, 26 Mar 2018 02:38:54 +0000
Message-ID: <37494.rc176968961@nixpkgs.nixlore.dev>
In-Reply-To: <37494.patch.0c95dee8cb44@nixpkgs.nixlore.dev>
References: <37494@nixpkgs.nixlore.dev> <37494.patch.0c95dee8cb44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37494#discussion_r176968961
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/krunner-pass/default.nix b/pkgs/tools/security/krunner-pass/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "akermu";
> +    repo = "krunner-pass";
> +    rev = "v1.3.0";
> +    sha256 = "032fs2174ls545kjixbhzyd65wgxkw4s5vg8b20irc5c9ak3pxm0";
> +  };
> +
> +  propagatedBuildInputs  = [

These build inputs should not need to be propagated.
Please change `propagatedBuildInputs` to `buildInputs`.
