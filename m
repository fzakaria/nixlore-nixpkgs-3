From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchpatch doesn't notice changes to other arguments
Date: Wed, 17 Oct 2018 08:06:01 +0000
Message-ID: <48567.c430530911@nixpkgs.nixlore.dev>
In-Reply-To: <48567@nixpkgs.nixlore.dev>
References: <48567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48567#issuecomment-430530911
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is common for every fixed-output derivation. When there is a hash, Nix doesn't build it again and thus also doesn't do anything with the modified arguments.

As soon as you make a change, you indeed need to modify the hash to determine the correct hash.
