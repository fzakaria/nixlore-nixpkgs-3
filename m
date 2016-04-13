From: "srp" <srp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoPackage: we don't need to build vendored packages
Date: Wed, 13 Apr 2016 00:09:33 +0000
Message-ID: <14493.c209158221@nixpkgs.nixlore.dev>
In-Reply-To: <14493@nixpkgs.nixlore.dev>
References: <14493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14493#issuecomment-209158221
X-GitHub-Login: srp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR was helpful for myself as well. I was working on updating some of the go packages, and found that if the version of the dependent package bundled in vendor/ doesn't match the one that nix has in its path, the compiler will break with errors such as source files not existing.
