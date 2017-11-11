From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enlightenment: 0.21.10 -> 0.22.0
Date: Sat, 11 Nov 2017 20:11:25 +0000
Message-ID: <31532.rc150392382@nixpkgs.nixlore.dev>
In-Reply-To: <31532.rc150390674@nixpkgs.nixlore.dev>
References: <31532@nixpkgs.nixlore.dev> <31532.rc150390674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31532#discussion_r150392382
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/enlightenment/enlightenment.nix b/pkgs/desktops/enlightenment/enlightenment.nix
> @@ -1,48 +1,53 @@
> [...]
> -  preConfigure = ''
> -    export USER_SESSION_DIR=$prefix/lib/systemd/user
> +  # Instead of setting owner to root and permissions to setuid/setgid
> +  # (which is not allowed for files in /nix/store) of some
> +  # enlightenment programs, the file $out/e-wrappers.nix is created,
> +  # containing the needed configuration for that purpose. It can be
> +  # used in the enlightenment module.
> +  patches = [ ./enlightenment.suid-exes.patch ];

In fact I have forgot to add the patch.
