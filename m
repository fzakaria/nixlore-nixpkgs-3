From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bash sources /etc/bashrc
Date: Sat, 20 Apr 2024 22:39:54 +0000
Message-ID: <16907.c2067805554@nixpkgs.nixlore.dev>
In-Reply-To: <16907@nixpkgs.nixlore.dev>
References: <16907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16907#issuecomment-2067805554
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs software still follows their system-wide configuration semantics.

Using Nixpkgs' bash outside of NixOS leads to unexpected side-effect, but those side-effects are not exclusive to `bash`. Singling-out `bash` here seems like it would cause more issue than it may solve.

`nix-shell` is not intended to be an isolation layer from the system.

I believe this issue can be closed under this understanding.

Usage of `bash` in tooling is not affected by this, the `rc` files being read only in interactive scenarios.

The issues this may cause should be handled where it happens.

* * *

If this is wrong, feel free to comment and detail why this should be re-opened. (Or re-open yourselves with explanation if you have the ability to do so.)
