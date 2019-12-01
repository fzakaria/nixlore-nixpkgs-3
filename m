From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc with musl target
Date: Sun, 01 Dec 2019 02:26:45 +0000
Message-ID: <71195.c560042317@nixpkgs.nixlore.dev>
In-Reply-To: <71195@nixpkgs.nixlore.dev>
References: <71195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71195#issuecomment-560042317
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> that's because you're cross compiling rustc itself

@nmattia But I'm not cross compiling (using none of the cross infrastructure), I'm just compiling with musl as my libc.

(I've also clarified with an edit that I have finished building `rustc`, the next build error is in compiling `cargo` with the finished `rustc`.)

My understanding of the situation from the linked issue https://github.com/rust-lang/rust/issues/40174 is that when the musl `--target` is given, rust compiles only static executables and libraries (not sure why, perhaps they thought that's the main thing you want to do with musl? If yes it that assumption should probably be discard), and proc macro crates need shared libs.

I think the Alpine patches in https://git.alpinelinux.org/aports/tree/community/rust?id=351e828ddb447e649acfc38775596d290f92cb05 handle this, also by introducing a custom targets (e.g. `x86_64-alpine-linux-musl` in `alpine-target.patch`). We probably have to do something similar.
