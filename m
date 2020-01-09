From: "curiousleo" <curiousleo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustPackages.clippy fails to compile: can't find crate fmt_macros
Date: Thu, 09 Jan 2020 11:03:27 +0000
Message-ID: <77358.c572511207@nixpkgs.nixlore.dev>
In-Reply-To: <77358@nixpkgs.nixlore.dev>
References: <77358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77358#issuecomment-572511207
X-GitHub-Login: curiousleo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There may be an alternative way of building clippy: together with rustc, via `--tools=clippy` in https://github.com/rust-lang/rust/blob/1.40.0/src/bootstrap/configure.py#L157, which is forwarded to the install script here: https://github.com/rust-lang/rust/blob/1.40.0/src/bootstrap/install.rs#L160
