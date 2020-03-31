From: "gtgteq" <gtgteq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] sssd: Port to samba-4.12
Date: Tue, 31 Mar 2020 06:56:05 +0000
Message-ID: <83815.rc400682151@nixpkgs.nixlore.dev>
In-Reply-To: <83815.rc400594317@nixpkgs.nixlore.dev>
References: <83815@nixpkgs.nixlore.dev> <83815.rc400594317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83815#discussion_r400682151
X-GitHub-Login: gtgteq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tevent/default.nix b/pkgs/development/libraries/tevent/default.nix
> @@ -20,7 +20,9 @@ stdenv.mkDerivation rec {
>    '';
>  
>    configureFlags = [
> -    "--bundled-libraries=NONE"
> +    # "--bundled-libraries=NONE"
> +    # ERROR: System library pytalloc-util of version 2.1.13 not found, and bundling disabled
> +    "--bundled-libraries=pytalloc-util"

Your PR is right and complete. I'll reduce this PR to contain only sssd's change.
