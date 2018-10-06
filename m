From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Trezor GPG agent
Date: Sat, 06 Oct 2018 09:04:32 +0000
Message-ID: <47891.rc223176830@nixpkgs.nixlore.dev>
In-Reply-To: <47891.rc222924850@nixpkgs.nixlore.dev>
References: <47891@nixpkgs.nixlore.dev> <47891.rc222924850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47891#discussion_r223176830
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/trezor-agent/default.nix b/pkgs/tools/security/trezor-agent/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +      --prefix PATH : ${lib.makeBinPath [ pinentry ]}
> +  '';
> +
> +  meta = with stdenv; {
> +    description = "Using Trezor as hardware SSH agent";
> +    homepage = https://github.com/romanz/trezor-agent;
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ jb55 np ];

Just to clarify, this is probably because you never tested the meta attributes locally. OfBorg does this very strictly (for exactly that reason, normally we don't evaluate these attributes when we simply build a package)

So no worries, catching this in OfBorg is completely normal. :)
