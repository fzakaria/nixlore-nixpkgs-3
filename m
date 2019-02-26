From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Set zip_safe to false for python to avoid: "ZIP does not support timestamps before 1980"
Date: Tue, 26 Feb 2019 19:42:42 +0000
Message-ID: <270.c467583872@nixpkgs.nixlore.dev>
In-Reply-To: <270@nixpkgs.nixlore.dev>
References: <270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270#issuecomment-467583872
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed this by invoking `export SOURCE_DATE_EPOCH=315532800 # 1980`. My `nix-shell` has a `mkDerivation`, so I put it in its `shellHook`.

I found this workaround in the [Python docs](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md). Certainly this is a ridiculous thing to have to do as an end user.
