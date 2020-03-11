From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust Application Migration to fetchCargoTarball Implementation
Date: Wed, 11 Mar 2020 22:25:14 +0000
Message-ID: <79975.c597910570@nixpkgs.nixlore.dev>
In-Reply-To: <79975@nixpkgs.nixlore.dev>
References: <79975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79975#issuecomment-597910570
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a big fear of mine, and would really suck. However, a lot of what this ticket is doing is making it easier to mirror / download / transfer the cargoDeps package without having to build it with Cargo itself. Since it's no longer a recursive fixed-output derivation, it shows up in the content-addressed source tarball mirror https://tarballs.nixos.org, so even users who aren't using the binary cache can pick it up, and even users who aren't using the hashed mirror can just download the tar.gz file and put it into the store or on an FTP server.

That's true, I wanted to state something different: if cargo alters its behavior and we get different hashes, we'll have to regenerate our hashes again when backporting patches to release-20.03 even if your changes get backported now.

I mentioned this to demonstrate that we can't promise deterministic cargo-hashes between unstable and release which is why I don't consider it a benefit that with your stuff backported you wouldn't need to regenerate cargo-hashes at the moment.

> is there a ticket about the cargo vendor update issues that I can check out to see how we've dealt with this in the past?

For instance #60668. The "fix" was to update all hashes. This isn't a totally bad thing, but also shows that we can't guarantee that you don't have to recompute hashes when backporting.
