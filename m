From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchurl: better support multiple hash types
Date: Sat, 14 May 2016 16:38:24 +0000
Message-ID: <15441.c219230038@nixpkgs.nixlore.dev>
In-Reply-To: <15441@nixpkgs.nixlore.dev>
References: <15441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15441#issuecomment-219230038
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 for reverting to sha256 in util-linux (your 2nd commit).

I'm less sure about the 1st commit. As long as nix will rebuild when changing hash type (that's unfortunate!), I think there is little value in allowing sha512 for newer nix, because old nix users cannot use the binaries produced by the new nix (they have to build it themself, as @vcunat pointed out in https://github.com/NixOS/nixpkgs/pull/15048#issuecomment-219149502).

Due to it being a mass-rebuild (!), I'd like to defer to others to decide whether to merge (the util-linux commit) to staging or master.
