From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: General infrastructure for packaging Python packages that use PyO3 / maturin to build native Rust extensions
Date: Mon, 08 Feb 2021 20:47:03 +0000
Message-ID: <83614.c775448664@nixpkgs.nixlore.dev>
In-Reply-To: <83614@nixpkgs.nixlore.dev>
References: <83614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83614#issuecomment-775448664
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream cryptography issue https://github.com/pyca/cryptography/issues/5771. 

`setuptools-rust` is problematic. Not only does it want to use cargo to build rust, which is fine, it also wants to fetch dependencies. Builds should not fetch dependencies.
