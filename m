From: "binarin" <binarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacs: add an option to install the C source
Date: Tue, 27 Sep 2016 08:16:38 +0000
Message-ID: <18985.r1683155@nixpkgs.nixlore.dev>
In-Reply-To: <18985@nixpkgs.nixlore.dev>
References: <18985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18985#pullrequestreview-1683155
X-GitHub-Login: binarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

And `Directory in which Emacs sources were found when Emacs was built` will not hold anyway, as build happens in temporary directory. One possible idea is to replace `fetchurl` with `fetchzip` and point `default-directory` directly to nix store.
