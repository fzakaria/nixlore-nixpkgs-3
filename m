From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Sat, 26 Sep 2026 18:56:45 +0000
Message-ID: <371092.rc4112405814@nixpkgs.nixlore.dev>
In-Reply-To: <371092.patch.7b1703988bee@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.patch.7b1703988bee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r4112405814
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260926185645.ALrdEm12vILAJKjHxU9YJ3Jn0cY-dB57hWtswOh6iV0@z>

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -159,6 +163,13 @@ rec {
>      config = "i686-unknown-linux-musl";
>    };
>  
> +  x86_64-linux-mlibc = {
> +    config = "x86_64-unknown-linux-mlibc";
> +  };
> +  i686-linux-mlibc = {

`pkgsCross.i686-linux-mlibc.bash` still fails linking ncurses with undefined `__stack_chk_fail_local`. Should fix that support or omit example in PR description until the dynamic path builds.
