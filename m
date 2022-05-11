From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage fails for projects with no dependencies in Cargo.toml
Date: Wed, 11 May 2022 07:58:47 +0000
Message-ID: <22737.c1123315316@nixpkgs.nixlore.dev>
In-Reply-To: <22737@nixpkgs.nixlore.dev>
References: <22737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22737#issuecomment-1123315316
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected to dc93e10397b6efadefe58fe0a74925595d273d75. Looks like the way `cargo vendor` works changed between 1.58 and 1.59.

```
❯ rustup run 1.58.1 cargo vendor
To use vendored sources, add this to your .cargo/config.toml for this project:

[source.vendored-sources]
directory = "vendor"
❯ rustup run 1.59.0 cargo vendor
There is no dependency to vendor in this project.
```

The `cargo-vendor-normalise` script [always expects the first kind of output](https://github.com/NixOS/nixpkgs/blob/634141959076a8ab69ca2cca0f266852256d79ee/pkgs/build-support/rust/fetch-cargo-tarball/cargo-vendor-normalise.py#L16=).
