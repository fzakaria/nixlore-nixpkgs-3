From: "mrobbetts" <mrobbetts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: Fix build with LibreSSL.
Date: Fri, 25 Aug 2017 23:36:22 +0000
Message-ID: <28457.rc135371805@nixpkgs.nixlore.dev>
In-Reply-To: <28457.rc135371147@nixpkgs.nixlore.dev>
References: <28457@nixpkgs.nixlore.dev> <28457.rc135371147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28457#discussion_r135371805
X-GitHub-Login: mrobbetts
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

I... think so? It's linked from the bug tracker at:
https://bugs.freebsd.org/bugzilla/show_bug.cgi?id=219781

Clicking around, I find a link to it:
https://svnweb.freebsd.org/ports/head/net/openldap24-server/files/patch-libressl?revision=442605&view=co&pathrev=442605

via:
https://svnweb.freebsd.org/ports/head/net/openldap24-server/files/patch-libressl?view=markup&pathrev=442605

Would this be more appropriate? I can change it if you think so.
