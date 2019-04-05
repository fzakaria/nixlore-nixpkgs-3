From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustup stable components not available
Date: Fri, 05 Apr 2019 11:46:09 +0000
Message-ID: <59005.c480246329@nixpkgs.nixlore.dev>
In-Reply-To: <59005@nixpkgs.nixlore.dev>
References: <59005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59005#issuecomment-480246329
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rustup is in nixpkgs. This version works:
```
$  rm -r ~/.rustup
$  rustup default stable-x86_64-unknown-linux-gnu
info: syncing channel updates for 'stable-x86_64-unknown-linux-gnu'
info: latest update on 2019-02-28, rust version 1.33.0 (2aa4c46cf 2019-02-28)
info: downloading component 'rustc'
 84.7 MiB /  84.7 MiB (100 %)   1.4 MiB/s ETA:   0 s                
info: downloading component 'rust-std'
 56.8 MiB /  56.8 MiB (100 %)   1.4 MiB/s ETA:   0 s                
info: downloading component 'cargo'
  4.4 MiB /   4.4 MiB (100 %)   1.4 MiB/s ETA:   0 s                
info: downloading component 'rust-docs'
  8.5 MiB /   8.5 MiB (100 %)   1.3 MiB/s ETA:   0 s                
info: installing component 'rustc'
info: installing component 'rust-std'
info: installing component 'cargo'
info: installing component 'rust-docs'
info: default toolchain set to 'stable-x86_64-unknown-linux-gnu'

  stable-x86_64-unknown-linux-gnu installed - rustc 1.33.0 (2aa4c46cf 2019-02-28)

$  rustup component add rustfmt                  
info: downloading component 'rustfmt'
  2.2 MiB /   2.2 MiB (100 %)   1.5 MiB/s ETA:   0 s                
info: installing component 'rustfmt'
$  rustfmt --help
Format Rust code

usage: /home/symphorien/.rustup/toolchains/stable-x86_64-unknown-linux-gnu/bin/rustfmt [options] <file>...
```
If you use nixpkgs's rustc and cargo, rustfmt and rls are available in 19.03. clippy is likely to never be in nixpkgs because it is too dependent on nightly features, and nixpkgs does not have nightly rust. You might also be interested in mozilla's rust overlay.
