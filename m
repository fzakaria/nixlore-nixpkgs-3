From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: General infrastructure for packaging Python packages that use PyO3 / maturin to build native Rust extensions
Date: Tue, 09 Feb 2021 08:59:47 +0000
Message-ID: <83614.c775778852@nixpkgs.nixlore.dev>
In-Reply-To: <83614@nixpkgs.nixlore.dev>
References: <83614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83614#issuecomment-775778852
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have made the cargo vendor handling a hook and I can now build the `tokenizers` package with `buildPythonPackage` and without any of the Rust platform stuff. I have to clean it up a bit and integrate the hook in the regular `buildRustPackage` as well and do a PR.
