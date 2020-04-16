From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Improvements to the NixOS Hardened Profile
Date: Thu, 16 Apr 2020 21:23:08 +0000
Message-ID: <73763.c614903630@nixpkgs.nixlore.dev>
In-Reply-To: <73763@nixpkgs.nixlore.dev>
References: <73763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73763#issuecomment-614903630
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working on hardening NixOS @kmcopper and @emilazy.
As I was struck by segfaults in the last few days and it took a while to find this issue, I want to add this here:
The freshly enabled allocator leads to segfaults in firefox (as you mentioned), thunderbird, rustc (yeah, all the mozilla related tools) and some background services that get started by evolution.

The easiest way to get a segfault that I found is running `rustc --crate-name ___ --print=file-names --crate-type bin --crate-type rlib --crate-type dylib --crate-type cdylib --crate-type staticlib --crate-type proc-macro --print=sysroot --print=cfg /dev/null` (in case it is useful for someone).
