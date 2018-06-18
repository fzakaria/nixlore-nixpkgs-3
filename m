From: "drostron" <drostron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pijul 0.8.0 -> 0.10.0
Date: Mon, 18 Jun 2018 02:59:02 +0000
Message-ID: <40622.c397930288@nixpkgs.nixlore.dev>
In-Reply-To: <40622@nixpkgs.nixlore.dev>
References: <40622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40622#issuecomment-397930288
X-GitHub-Login: drostron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I ran into the same failure when introducing this as an overlay. I had to override `buildRustPackage`'s `buildPhase` removing the `--frozen` flag. That worked, but I'm not familiar enough with Rust builds to know the ramifications.
