From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geant4: 10.5.1 -> 10.6.0
Date: Sat, 01 Feb 2020 22:58:10 +0000
Message-ID: <78775.rc373807182@nixpkgs.nixlore.dev>
In-Reply-To: <78775.patch.677a52f62ede@nixpkgs.nixlore.dev>
References: <78775@nixpkgs.nixlore.dev> <78775.patch.677a52f62ede@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78775#discussion_r373807182
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/geant4/default.nix b/pkgs/development/libraries/physics/geant4/default.nix
> @@ -36,14 +36,23 @@
> [...]
> +    sha256 = "169ikv2sssfbqml7bs146dj035xifxm9b12r4rzmgpvswfhca90l";
>    };
>  
> +  # This patch fixes crash when set -u is enabled
> +  patches = [
> +    (fetchpatch {
> +      name = "bash-variable-fix.patch";
> +      url = "https://bugzilla-geant4.kek.jp/attachment.cgi?id=603&action=diff&collapsed=&headers=1&format=raw";

I believe this patch is incorrect. It produces a bash code that looks like
```bash
if [ -z "${PATH+}" ] ; then
  export PATH="$geant4_envbindir"
else
  export PATH="$geant4_envbindir":${PATH}
fi
```
The if statement is never false and that breaks the environment:
```
% [ -z "${PATH+}" ] && echo q
q
% [ -z "${NOTATHING+}" ] && echo q
q
```
You probably want `${PATH-}`, e.g. see https://wiki.bash-hackers.org/syntax/pe#use_a_default_value
