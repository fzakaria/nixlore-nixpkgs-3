From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iputils: 20180629 -> 20190324
Date: Sun, 24 Mar 2019 21:57:17 +0000
Message-ID: <58224.rc268455006@nixpkgs.nixlore.dev>
In-Reply-To: <58224.rc268454803@nixpkgs.nixlore.dev>
References: <58224@nixpkgs.nixlore.dev> <58224.rc268454803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58224#discussion_r268455006
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/iputils/default.nix b/pkgs/os-specific/linux/iputils/default.nix
> @@ -21,62 +19,33 @@ in stdenv.mkDerivation {
> [...]
> +  '' +
> +    # I don't know what's going on but docbook5 examples don't have `xmlns:db`
> +    # and I found that dropping the `:db` part fixes manpage generation,
> +    # especially by removing space/indent issues that were ugly but also
> +    # managed to adds spaces before the command char ('.') resulting
> +    # in raw groff commands in the output :/.
> +  ''
> +    sed -i 's,xmlns:db,xmlns,' doc/*xml

Yeah, it looks like they do use the default namespace, not the explicit `db` one:

https://github.com/iputils/iputils/blob/991916bf6ee6469285621e47038ee7aeab6ce9e8/doc/rarpd.xml#L1
