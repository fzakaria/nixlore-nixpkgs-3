From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Telega voip support
Date: Thu, 25 Feb 2021 15:42:07 +0000
Message-ID: <76779.c785995771@nixpkgs.nixlore.dev>
In-Reply-To: <76779@nixpkgs.nixlore.dev>
References: <76779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76779#issuecomment-785995771
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cab404 I've essentially rewritten most of your original expression:
- Changed the upstream. Guix had also changed it so I went with what they did.
- I try to be compatible with MacOS, but I don't have a MacOS machine so I can't test this.
- I made it multi-output
- Fixed a couple of things it tries to `dlopen` by adding relevant paths to the rpath
- Added meta
- Added version
- No longer using `clangStdev`
