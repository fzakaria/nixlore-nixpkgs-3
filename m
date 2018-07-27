From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zlib headers are not linked in ~/.nix-profile/include.
Date: Fri, 27 Jul 2018 07:48:22 +0000
Message-ID: <44144.c408340562@nixpkgs.nixlore.dev>
In-Reply-To: <44144@nixpkgs.nixlore.dev>
References: <44144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44144#issuecomment-408340562
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zlib is used by many libraries already without any problem. zlib library is a multioutput library (see the doc for more details) so your dependency should include `zlib.dev` : 
$  nix-build -A zlib.dev ~/nixpkgs

As a general tip, you can install nix-locate via nix-env and then run `nix-locate zlib.h` to find the correct output.
