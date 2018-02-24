From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: Refactor to generic builder
Date: Sat, 24 Feb 2018 02:03:55 +0000
Message-ID: <35381.c368188610@nixpkgs.nixlore.dev>
In-Reply-To: <35381@nixpkgs.nixlore.dev>
References: <35381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35381#issuecomment-368188610
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Go 1.10 expression may diverge more from Go 1.9 expression when `buildGoPackage` is switched to Go 1.10 (without breaking any dependent packages).  The copy of 1.8 expression had to be slightly adjusted in 1.8 -> 1.9 [transition](https://github.com/NixOS/nixpkgs/commit/2be4d53faa14d873fa8d8584382c7ef9afbd0248): 07d2a5b4124d909f128345012aa9ea708a3e2d93 (although this change would not have hurt 1.8 if the expression was already generalized).
