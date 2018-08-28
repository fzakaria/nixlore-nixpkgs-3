From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] coreutils: use openssl for faster *sum tools
Date: Tue, 28 Aug 2018 19:35:09 +0000
Message-ID: <44937.c416713195@nixpkgs.nixlore.dev>
In-Reply-To: <44937@nixpkgs.nixlore.dev>
References: <44937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44937#issuecomment-416713195
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted stdenv with minimal coreutils and default `coreutils` attribute with features like openssl, but I'm giving that up.  There are too many trivial references like `${coreutils}/bin/true` to have the heavier default, killing my target not to blow rebuilds due to openssl updates.  I'll go with a separate attribute name, at least for now.  I'll file a PR against staging when it's in some shape (very soon, I hope).
