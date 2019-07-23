From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.joblib fails on Darwin
Date: Tue, 23 Jul 2019 03:54:55 +0000
Message-ID: <65286.c514043869@nixpkgs.nixlore.dev>
In-Reply-To: <65286@nixpkgs.nixlore.dev>
References: <65286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65286#issuecomment-514043869
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Never mind. This is caused by #64962. I'll fix it there.~~

On the master branch, I removed the derivation from the nix store with `nix-store --delete --ignore-liveness  /nix/store/dix39a6m4w7a5vw6bg0h85ip8dr538in-python3.7-joblib-0.13.2` and I built it without substitutes; `nix-build --option build-use-substitutes false -A python3Packages.joblib` failed with the same message. This is not caused by #63962, but help me discover it due to the update of the requests python package.
