From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add ibus-engines.rime
Date: Tue, 01 Dec 2020 10:33:18 +0000
Message-ID: <87735.rc533297728@nixpkgs.nixlore.dev>
In-Reply-To: <87735.patch.a23830fb970f@nixpkgs.nixlore.dev>
References: <87735@nixpkgs.nixlore.dev> <87735.patch.a23830fb970f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87735#discussion_r533297728
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-rime/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-rime/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  nativeBuildInputs = [ cmake pkg-config ];
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +  dontUseCmakeConfigure = true;
> +
> +  prePatch = ''
> +    substituteInPlace Makefile \
> +       --replace 'cmake' 'cmake -DRIME_DATA_DIR=${brise}/share/rime-data'

You should be able to specify this in `cmakeFlags`, see https://github.com/NixOS/nixpkgs/pull/77877/files#diff-22b83f2a09917d6f17fa4fb028cd36fd499c7d046298d46202d60a2fea4dde9fR39-R43

in combination with https://github.com/NixOS/nixpkgs/pull/77877#discussion_r491836081
