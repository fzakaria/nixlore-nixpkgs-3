From: "evhan" <evhan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chicken: fix egg installation by preserving compiled libdir
Date: Sun, 27 Jan 2019 01:37:22 +0000
Message-ID: <54109.c457881214@nixpkgs.nixlore.dev>
In-Reply-To: <54109@nixpkgs.nixlore.dev>
References: <54109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54109#issuecomment-457881214
X-GitHub-Login: evhan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't recall changing it, but it's possible I did! In any case, I'll remember to test with a read-only store in the future, sorry about that.

I've just made `/nix/store` read-only using the instructions [here](https://nixos.org/nix/manual/#ssec-relnotes-1.2) and I see the same error you do, which makes sense as `chicken-install` is attempting to write to files under the package's install path.

Either way, I think the current build instructions are slightly more complicated than they need to be, and having that install/load path mismatch in the result isn't ideal (even if most people won't come up against it since they'll be stopped short by the read-only store).
