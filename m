From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onboard: 1.4.1
Date: Mon, 04 Dec 2017 18:34:53 +0000
Message-ID: <24986.c349059409@nixpkgs.nixlore.dev>
In-Reply-To: <24986@nixpkgs.nixlore.dev>
References: <24986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24986#issuecomment-349059409
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this should be enough. `hunspell` is a [multiple output derivation](https://nixos.org/nixpkgs/manual/#chap-multiple-output) and the files needed for pkgconfig to find it are in the `dev` output. When using `hunspell` as a direct dependency, the dev output is available to onboard, but when it is hidden inside `hunspellWithDicts`, the dev output is not propagated making the pkgconfig unable to find it.
