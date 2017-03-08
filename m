From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] psi-plus: init at 0.16.572.639
Date: Wed, 08 Mar 2017 22:29:51 +0000
Message-ID: <23597.rc105041000@nixpkgs.nixlore.dev>
In-Reply-To: <23597.rc105029985@nixpkgs.nixlore.dev>
References: <23597@nixpkgs.nixlore.dev> <23597.rc105029985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23597#discussion_r105041000
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  NIX_CFLAGS_COMPILE="-I${qca2}/include/QtCrypto";
> +
> +  NIX_LDFLAGS="-lqca";
> +
> +  enableParallelBuilding = true;
> +
> +  meta = {
> +    description = "Psi+, an XMPP (Jabber) client";

Thank you for the review, I updated the pull request. `which` is needed, otherwise `configure` fails with `You don't seem to have 'make' or 'gmake' in your PATH.`.
