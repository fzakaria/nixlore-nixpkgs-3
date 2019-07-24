From: "SimonSapin" <SimonSapin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbindgen: Disable tests rather than abusing RUSTC_BOOTSTRAP
Date: Wed, 24 Jul 2019 07:24:24 +0000
Message-ID: <65303.c514513310@nixpkgs.nixlore.dev>
In-Reply-To: <65303@nixpkgs.nixlore.dev>
References: <65303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65303#issuecomment-514513310
X-GitHub-Login: SimonSapin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would be no different from https://github.com/NixOS/nixpkgs/pull/64733.

It’s not about the final executable being “pure”. It’s about creating a situation where your process is gonna start failing when you update your toolchain to a version where a breaking change was made to an unstable feature, and normalizing other projects doing the same.

It’s an important goal of Rust that updating from one toolchain to the next on the Stable release channel be as painless as possible. There is a strong promise of stability, but it needs boundaries to be viable. Experimental stuff only being available when one knowingly opts into the Nightly channel (or compiles their own rustc) is part of that story.
