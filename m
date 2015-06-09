From: "unjordy" <unjordy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage fetch-builder.sh fails if package doesn't contain Cargo.lock
Date: Tue, 09 Jun 2015 09:16:01 +0000
Message-ID: <8186.c110286626@nixpkgs.nixlore.dev>
In-Reply-To: <8186@nixpkgs.nixlore.dev>
References: <8186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8186#issuecomment-110286626
X-GitHub-Login: unjordy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wizeman Hmm, `cargo fetch` should definitely pick up on a patched in `Cargo.lock`. But the `cargo update` process definitely isn't ideal at the moment. Better support for repositories that aren't crates.io would be great both for us and for Rust in the enterprise; I might be submitting some pull requests to Cargo when I get the chance if there are no (perhaps undocumented) existing options for our Cargo use case.
