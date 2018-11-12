From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netselect: 0.3 -> 0.4
Date: Mon, 12 Nov 2018 22:25:57 +0000
Message-ID: <50283.rc232833746@nixpkgs.nixlore.dev>
In-Reply-To: <50283.rc232819767@nixpkgs.nixlore.dev>
References: <50283@nixpkgs.nixlore.dev> <50283.rc232819767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50283#discussion_r232833746
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/netselect/default.nix b/pkgs/tools/networking/netselect/default.nix
> @@ -1,19 +1,28 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace netselect-apt \
> +      --replace "/usr/bin/" ""
> +  '';
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  installPhase = ''

The makefile has an install target but it needs to be heavily patched for nixpkgs. It would have been something like:
```shell
    substituteInPlace Makefile \
      --replace "chown root netselect && chmod u+s netselect" "" \
      --replace "-o root" "" \
      --replace "-g root" "" \
      --replace "4755" "0755"
```

In the end it's actually more efficient to write 2 `install` lines! :)
I was careful to run pre and post hooks when overriding a full phase.
