From: "butterflya" <butterflya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: OpenJDK 9 ea
Date: Fri, 14 Jul 2017 13:44:03 +0000
Message-ID: <27194.rc127459136@nixpkgs.nixlore.dev>
In-Reply-To: <27194.rc126288132@nixpkgs.nixlore.dev>
References: <27194@nixpkgs.nixlore.dev> <27194.rc126288132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27194#discussion_r127459136
X-GitHub-Login: butterflya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/9.nix b/pkgs/development/compilers/openjdk/9.nix
> @@ -0,0 +1,255 @@
> [...]
> +        # glibc 2.24 deprecated readdir_r so we need this
> +        # See https://www.mail-archive.com/openembedded-devel@lists.openembedded.org/msg49006.html
> +        "--with-extra-cflags=-Wno-error=deprecated-declarations -Wno-error=format-contains-nul -Wno-error=unused-result"
> +    ''
> +    + lib.optionalString minimal "\"--disable-headful\""
> +    + ");";
> +
> +    NIX_LDFLAGS= lib.optionals (!minimal) [

@0xABAB was removed from the NixOS organisation for being too helpful from what I can see. :')

Let me see if I help...

/usr/lib/x86_64-linux-gnu/pkgconfig/xinerama.pc is in Debian unstable amd64. If the nix packaging doesn't have such file, that would seem surprising to me at least. If there really is no such file, then that should ideally be filed as a bug.

Just add a `# FIXME replace with pkg-config call once <referred issue>` is fixed` and call it done is my recommendation.
