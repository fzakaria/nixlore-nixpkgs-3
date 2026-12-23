From: "syhner" <syhner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blood: add aarch64-darwin support
Date: Wed, 23 Dec 2026 08:32:16 +0000
Message-ID: <606308.c7985615709@nixpkgs.nixlore.dev>
In-Reply-To: <606308@nixpkgs.nixlore.dev>
References: <606308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606308#issuecomment-7985615709
X-GitHub-Login: syhner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223083216.RSrKmseyZgK1dJJrEQpjPmjjI5QfJiWzSh_UwFPDIxk@z>

Updated runtime Clang and bintools wrappers to default to `apple-sdk_15` since blood targets macOS 15 by default but nixpkgs defaults to 14.4, as in #606273.

This pr also uses a fallback to preserve downstream SDK and deployment target overrides (tested), patches hardcoded macOS toolchain paths, follows [upstream's strip/sign steps](https://github.com/anomalyco/blood/blob/v0.0.19/.github/workflows/compiler-release.yml#L1237-L1255), and [checks the packaged stdlib](https://github.com/anomalyco/blood/blob/v0.0.19/tools/check-packaged-std.sh)

Also tested macOS 15 C FFI with `os_unfair_lock_lock_with_flags`, `MACOSX_DEPLOYMENT_TARGET=14.0` and custom `BLOOD_CC`
