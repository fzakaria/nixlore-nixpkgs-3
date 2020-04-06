From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] Cross compilation fixes [april 2020]
Date: Mon, 06 Apr 2020 18:46:59 +0000
Message-ID: <84415.rc404311618@nixpkgs.nixlore.dev>
In-Reply-To: <84415.rc404172998@nixpkgs.nixlore.dev>
References: <84415@nixpkgs.nixlore.dev> <84415.rc404172998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84415#discussion_r404311618
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
> @@ -88,7 +90,7 @@ stdenv.mkDerivation {
>  
>    makeFlags = [
>      "prefix=\${out}"
> -    "SHELL_PATH=${stdenv.shell}"
> +    "SHELL_PATH=${if (stdenv.hostPlatform != stdenv.buildPlatform) then "/bin/sh" else stdenv.shell}"

Yeah - patch-shebangs.sh bails out when the path is in the nix store.

I'll leave this change out of this set for now. Using /bin/sh is definitely not good, so some other fix is needed. Git will still build, you just can't run some of its shell scripts.
