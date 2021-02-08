From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: General infrastructure for packaging Python packages that use PyO3 / maturin to build native Rust extensions
Date: Mon, 08 Feb 2021 14:39:11 +0000
Message-ID: <83614.c775195297@nixpkgs.nixlore.dev>
In-Reply-To: <83614@nixpkgs.nixlore.dev>
References: <83614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83614#issuecomment-775195297
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't completely analyzed the situation yet but this will likely be required for Nixpkgs soon as `python3Packages.cryptography` just introduced a Rust dependency in version 3.4: https://cryptography.io/en/latest/changelog.html#v3-4 (though it looks like we can temporarily disable it for 3.4.x: #112402, https://github.com/pyca/cryptography/blob/3.4.1/setup.py#L45)

Unfortunately it also looks like it needs to fetch some Rust dependencies which might be pretty tricky in Nixpkgs:
- https://github.com/pyca/cryptography/blob/3.4.1/src/rust/Cargo.lock
- https://github.com/NixOS/nixpkgs/pull/101771/files#r512162488

I'm not yet familiar with PyO3 and maturin but at least PyO3 and PEP 517 seem to be relevant for Cryptography.
