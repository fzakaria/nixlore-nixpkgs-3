From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python: use fixed-point combinator, add pkgs to interpreter
Date: Sun, 04 Dec 2016 11:03:37 +0000
Message-ID: <20893.c264697248@nixpkgs.nixlore.dev>
In-Reply-To: <20893@nixpkgs.nixlore.dev>
References: <20893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20893#issuecomment-264697248
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a smaller change than I proposed in https://github.com/NixOS/nixpkgs/pull/16784.

All packages work just fine with this change. With this change I don't think it will be possible anymore to have overrides of `self` inside the package set. This was done in the past to make chains of packages use a different version. While that sounds useful it is also very fragile since Python can handle only one version of a package at a time.
