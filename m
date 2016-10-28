From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enhance gnupg experience on OS X
Date: Fri, 28 Oct 2016 21:44:19 +0000
Message-ID: <16286.rc85615468@nixpkgs.nixlore.dev>
In-Reply-To: <16286.rc85613241@nixpkgs.nixlore.dev>
References: <16286@nixpkgs.nixlore.dev> <16286.rc85613241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16286#discussion_r85615468
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pinentry-mac/default.nix b/pkgs/tools/security/pinentry-mac/default.nix
> @@ -17,6 +17,10 @@ stdenv.mkDerivation rec {
>      mv build/Release/pinentry-mac.app $out/Applications
>    '';
>  
> +  passthru = {
> +    binaryPath = "Applications/pinentry-mac.app/Contents/MacOS/pinentry-mac";

Did not appreciate existence of a separate qt5 expression. In that case it's 2 places to hardcode things either way. So it's fine to keep it as is, I guess.
