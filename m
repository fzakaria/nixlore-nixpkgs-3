From: "juanqp07" <juanqp07@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nori, nori-cli: init at 1.3.5
Date: Tue, 15 Dec 2026 22:24:27 +0000
Message-ID: <585652.c7751851152@nixpkgs.nixlore.dev>
In-Reply-To: <585652@nixpkgs.nixlore.dev>
References: <585652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585652#issuecomment-7751851152
X-GitHub-Login: juanqp07
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215222427.EUHLWWFivzHRuQ_G32FLV-DgMh7ZA866dKL3mfCthBQ@z>

Thanks for taking the time to review this!

I've pushed a follow-up addressing your suggestions:

- Removed duplicated "common.nix" files and consolidated the workspace "Cargo.lock" into a single shared copy.
- Added "aarch64-linux" support, including the matching Skia binaries for the desktop package.
- Documented why the full test suite is disabled, while keeping the installation checks enabled.
- Updated "sourceProvenance" to distinguish between the application built from source and the prebuilt Skia binaries.
- Added you as a co-maintainer of both packages.
- Kept the UniFFI Git dependency explicitly pinned through "outputHashes".

The updated revision still needs a fresh build check, particularly on "aarch64-linux".

Thanks again for your feedback!
