From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: Fix build with LibreSSL.
Date: Fri, 25 Aug 2017 23:28:20 +0000
Message-ID: <28457.rc135371147@nixpkgs.nixlore.dev>
In-Reply-To: <28457.patch.348de47abb39@nixpkgs.nixlore.dev>
References: <28457@nixpkgs.nixlore.dev> <28457.patch.348de47abb39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28457#discussion_r135371147
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openldap/default.nix b/pkgs/development/libraries/openldap/default.nix
> @@ -8,6 +8,14 @@ stdenv.mkDerivation rec {
>      sha256 = "091qvwk5dkcpp17ziabcnh3rg3m7qwzw2pihfcd1d5fdxgywzmnd";
>    };
>  
> +  patches = [
> +    (fetchurl {
> +      url = "https://bz-attachments.freebsd.org/attachment.cgi?id=183223";

Is this url stable?
