From: "alex09x" <alex09x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust-analyzer: excessive memory usage on Windows WSL2 with large Cargo workspaces
Date: Tue, 15 Dec 2026 01:26:52 +0000
Message-ID: <522209.c7719926889@nixpkgs.nixlore.dev>
In-Reply-To: <522209@nixpkgs.nixlore.dev>
References: <522209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522209#issuecomment-7719926889
X-GitHub-Login: alex09x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the Nix vs rustup comparison, could you include the full output of `rust-analyzer --version` for each binary and check which one the editor actually launched? I'd also record the server's RSS separately from cargo and rustc during the same edit.

I ran into that measurement issue benchmarking [Rust Intelligence](https://github.com/alex09x/rust-intelligence#measured). A background check can change the peak quite a bit even when the server's own memory barely moves.
