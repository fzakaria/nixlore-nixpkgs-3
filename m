From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using clang is impure
Date: Thu, 24 Jan 2019 23:04:36 +0000
Message-ID: <24697.c457391891@nixpkgs.nixlore.dev>
In-Reply-To: <24697@nixpkgs.nixlore.dev>
References: <24697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24697#issuecomment-457391891
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems reasonable to search /usr/lib for libraries IMO. I don't think we want to handicap our compilers just for the sake of purity. The sandbox should make these inaccessible in Nix builds, but outside of Nix, users may have legitimate reasons for needing /usr/lib.
