From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-prefetch-git doesn't provide correct hash if submodules are in use
Date: Sun, 02 Jul 2017 05:53:02 +0000
Message-ID: <27033.c312472679@nixpkgs.nixlore.dev>
In-Reply-To: <27033@nixpkgs.nixlore.dev>
References: <27033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27033#issuecomment-312472679
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That line isn't the solution, but the culprit. fetchgit defaults to fetchSubmodules = true, while nix-prefetch-git defaults to false.

[This line](https://github.com/NixOS/nixpkgs/blob/756e69bf97c5170408b9511d57c04f4c772c458d/pkgs/build-support/fetchgit/nix-prefetch-git#L358) prints true in either case, it was probably supposed to be `"$fetchSubmodules"` instead of `"fetchSubmodules"`

One of them needs to be changed to match the other, but changing fetchgit would require fixing a lot of hashes in nixpkgs (and private packages), so it's better to fix nix-prefetch-git
