From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: depending on derivation (built with Meson): derivation not added to PKG_CONFIG_PATH; derivation's own PKG_CONFIG_PATH not inherited
Date: Mon, 06 Aug 2018 22:28:51 +0000
Message-ID: <44515.c410872981@nixpkgs.nixlore.dev>
In-Reply-To: <44515@nixpkgs.nixlore.dev>
References: <44515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44515#issuecomment-410872981
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that you are overriding the default phases. That is not recommended because they often do some extra things, like running [pre/post-phase hooks](https://github.com/NixOS/nixpkgs/blob/8397411b4011cc5cd78f629e91b7635898e466d5/pkgs/stdenv/generic/setup.sh#L993), or, as in this case, [propagating the dependencies](https://github.com/NixOS/nixpkgs/blob/8397411b4011cc5cd78f629e91b7635898e466d5/pkgs/stdenv/generic/setup.sh#L1105-L1133).
