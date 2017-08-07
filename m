From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cc-wrapper: Hygiene and `set -u`
Date: Mon, 07 Aug 2017 13:38:13 +0000
Message-ID: <27672.c320665698@nixpkgs.nixlore.dev>
In-Reply-To: <27672@nixpkgs.nixlore.dev>
References: <27672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27672#issuecomment-320665698
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Postgresql `./configure` is broken because `/nix/store/…-glibc-2.25/lib/librt.so.1` has `/nix/store/…-bootstrap-glibc/lib` in its `RUNPATH`; previously it had no `RUNPATH`. This may happen if `NIX_DONT_SET_RPATH` is not respected…
