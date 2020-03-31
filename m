From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] sssd: Port to samba-4.12
Date: Tue, 31 Mar 2020 01:44:58 +0000
Message-ID: <83815.rc400594317@nixpkgs.nixlore.dev>
In-Reply-To: <83815.patch.2ef17b38fbc7@nixpkgs.nixlore.dev>
References: <83815@nixpkgs.nixlore.dev> <83815.patch.2ef17b38fbc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83815#discussion_r400594317
X-GitHub-Login: jtojnar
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

Please switch tevent to Python 3 as described in https://github.com/NixOS/nixpkgs/issues/82489.
