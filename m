From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libuv: 1.7.5 -> 1.9.0
Date: Tue, 26 Apr 2016 17:21:37 +0000
Message-ID: <14973.c214817599@nixpkgs.nixlore.dev>
In-Reply-To: <14973@nixpkgs.nixlore.dev>
References: <14973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14973#issuecomment-214817599
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So if we don't want to retain multiple versions, let's not do the whole `mapAttrs` blah blah because it adds mental overhead to those reading the package definition.

Even better, we could remove the `mkWithAutotools` and `mkWithoutAutotools` and just use a simple streamlined call to `mkDerivation`.
