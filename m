From: "bdimcheff" <bdimcheff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Atom fails to launch with `Module did not self-register
Date: Tue, 06 Sep 2016 14:34:47 +0000
Message-ID: <16888.c244969867@nixpkgs.nixlore.dev>
In-Reply-To: <16888@nixpkgs.nixlore.dev>
References: <16888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16888#issuecomment-244969867
X-GitHub-Login: bdimcheff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this problem too with the latest unstable.  After messing with it for a while, I realized if I built it locally (instead of using the binary cache) it worked fine.  I did `nix-build '<nixpkgs>' -A atom  --check` to rebuild and now it just works.  I don't know why hydra is producing bad builds.

FWIW the "module did not self-register" error usually means there's a mismatch between the node version and the compiled version of a c module.  I would assume that in this case, patchelf or something is mangling the module so it doesn't load, since a mismatched node version seems unlikely.
