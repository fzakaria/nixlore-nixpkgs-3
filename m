From: "HugoReeves" <HugoReeves@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] topgrade: 3.6.0 -> 3.7.1
Date: Tue, 14 Jan 2020 21:00:11 +0000
Message-ID: <77250.c574371739@nixpkgs.nixlore.dev>
In-Reply-To: <77250@nixpkgs.nixlore.dev>
References: <77250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77250#issuecomment-574371739
X-GitHub-Login: HugoReeves
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to break MacOS, or at least Catalina. The relevant comment lies in the [v3.7.0 release notes](https://github.com/r-darwish/topgrade/releases/tag/v3.7.0), 'Add desktop notifications on failed steps (currently only in macOS)'. This requires a `buildInputs = stdenv.lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Foundation ];`

I am submitting a PR to fix this.
