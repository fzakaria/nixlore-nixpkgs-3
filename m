From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steam: add wrapper testing for libGL
Date: Sat, 30 Dec 2017 21:06:22 +0000
Message-ID: <33213.rc159129550@nixpkgs.nixlore.dev>
In-Reply-To: <33213.patch.f4c9cc6878ee@nixpkgs.nixlore.dev>
References: <33213@nixpkgs.nixlore.dev> <33213.patch.f4c9cc6878ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33213#discussion_r159129550
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/chrootenv.nix b/pkgs/games/steam/chrootenv.nix
> @@ -103,7 +106,15 @@ in buildFHSUserEnv rec {
> [...]
>  
> -  runScript = "steam";
> +  runScript = writeScript "steam-wrapper.sh" ''
> +    #!${stdenv.shell}
> +    glxinfo >/dev/null 2>&1
> +    if [ ! "$?" = "0" ]; then
> +      echo "*** WARNING: Test for 32-bit libGL unsuccessful."
> +      echo "             This could mean you forgot to activate hardware.opengl.driSupport32Bit"

This should go into `stderr`. Also,  heredoc would be preferrable:
```
cat <<EOF > /dev/stderr
WARNING: Test for 32-bit libGL unsuccessful.
This could mean you forgot to activate hardware.opengl.driSupport32Bit
EOF
```
