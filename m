From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: fix stdenv-darwin; remove Bison dependency
Date: Tue, 23 Apr 2019 19:31:39 +0000
Message-ID: <59553.c485942868@nixpkgs.nixlore.dev>
In-Reply-To: <59553@nixpkgs.nixlore.dev>
References: <59553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59553#issuecomment-485942868
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the cross build, because the `optional` messes with `nativeBuildInputs` (due to some splicing magic I don't understand) and causes the host's `bison` to be used. I think we need to use `buildPackages.bison`.
