From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-tweak-tool-3.22 does not start; confused dependencies.
Date: Fri, 03 Feb 2017 18:43:13 +0000
Message-ID: <21851.c277327745@nixpkgs.nixlore.dev>
In-Reply-To: <21851@nixpkgs.nixlore.dev>
References: <21851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21851#issuecomment-277327745
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @dezgeg as far as I understand, it means that all derivations that have gnome-shell as a dependency have a hidden Python 3 input that the derivation doesn't know about (and may or may not build without it)? Is that correct?  :scream_cat:

Correct. Propagating build inputs is something to be careful with. In this case, certain programs likely need a Python interpreter with a certain set of packages. In that case it makes more sense to have the Python env as `buildInput`. `patchShebangs` will then take care of pointing the shebang to that env.
