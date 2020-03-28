From: "glittershark" <glittershark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: General infrastructure for packaging Python packages that use PyO3 / maturin to build native Rust extensions
Date: Sat, 28 Mar 2020 18:51:16 +0000
Message-ID: <83614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83614
X-GitHub-Login: glittershark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've encountered two separate (not currently provided by nixpkgs) python packages that are built with [maturin](https://github.com/PyO3/maturin) in the last week - [orjson](https://github.com/ijl/orjson) and [tokenizers](https://github.com/huggingface/tokenizers) - and I can only imagine both that there are more out there, and that more are coming. I have orjson packaged [very jankily](https://gist.github.com/glittershark/1d9e87fa2c713bdaa0aa69d4f6327415) by building it as a Rust crate directly using [naersk](https://github.com/nmattia/naersk), then stripping off the env vars from the resulting derivation and throwing them unceremoniously into `buildPythonPackage`. That *works*, but not in a way that I'd even dream of submitting it to nixpkgs - now that I've encountered my second package built using maturin it really is beginning to feel like this is something that `buildPythonPackage` should "just" handle transparently, the way it does Python packages with C extensions built-in. Anyone have any thoughts?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83614
