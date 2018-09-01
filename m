From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Deprecate string configureFlags
Date: Sat, 01 Sep 2018 11:35:10 +0000
Message-ID: <45886.c417853361@nixpkgs.nixlore.dev>
In-Reply-To: <45886@nixpkgs.nixlore.dev>
References: <45886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45886#issuecomment-417853361
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> especially once we use the Nix 2.0 feature to go directly to bash arrays

Yes, _when_ we get to use the feature this will make sense. But currently we do not, and as the code for using it doesn't exist, it obviously won't make it to 18.09.

And if/when we do it, it doesn't make sense to single out just `configureFlags`, there are other cases like `makeFlags` that should be switched out in the same go. 

So as such, the situation as in @edolstra's comment seems to still hold: https://github.com/NixOS/nixpkgs/pull/15799#issuecomment-242747833
