From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: General infrastructure for packaging Python packages that use PyO3 / maturin to build native Rust extensions
Date: Mon, 26 Oct 2020 12:22:43 +0000
Message-ID: <83614.c716512024@nixpkgs.nixlore.dev>
In-Reply-To: <83614@nixpkgs.nixlore.dev>
References: <83614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83614#issuecomment-716512024
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @bbigras.
Have you tried again since then?

I'm working on anki update (#78449), and since there is a Cargo.toml/Cargo.lock I found it easier to package that with `buildRustPackage` which does all the heavy lifting on the rust side.
The final product is a `*-cp38-cp38-manylinux1_x86_64.whl` file (that's a wheel?) so definitely a python thing, not sure what I'm missing out by not using `buildPythonPackage` on that front... It's for a pythonApplication which aren't gated by python subversion so I don't really care about the parallel availability within each python namespace but there might be other problems?

Here's what it (currently) looks like: https://github.com/martinetd/nixpkgs/blob/anki/pkgs/games/anki/rspy/default.nix

Now I'm finally done with that, I just noticed I actually need orjson next, so if I publish my work on anki so our interests might coincide a bit.
I'm not sure how clean that is but for now I'll just try doing something similar for it and adding it to pkgs/top-level/python-packages.nix as a rustPackage.. Let's see how that fares and how I can reuse that.

Comments/yells/whatever welcome -- I'll probably open a PR just for orjson to test the water :P
