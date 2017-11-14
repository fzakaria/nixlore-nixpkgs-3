From: "mbrock" <mbrock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Tue, 14 Nov 2017 15:28:18 +0000
Message-ID: <31150.c344294643@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#issuecomment-344294643
X-GitHub-Login: mbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried running with `RUST_LOG=debug` and saw what appears to be an infinite loop in the dependency fixpoint calculation.

Aha, workspaces... It's not my project and I'm not experienced with Rust so I didn't think about that.

For my purposes, I ultimately want the `cli` project's binary, which depends on the `ethabi` subproject, which in turn doesn't depend on the other subprojects.

Maybe there's some hacky way I can work around the workspace thing...
