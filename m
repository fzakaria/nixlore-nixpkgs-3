From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildRustCrate: add heuristic to picking the right binary source files
Date: Fri, 07 Sep 2018 07:10:41 +0000
Message-ID: <46210.c419345152@nixpkgs.nixlore.dev>
In-Reply-To: <46210@nixpkgs.nixlore.dev>
References: <46210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46210#issuecomment-419345152
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46210&attempt_id=2fd0d8a8-5546-4ef2-8e1b-da38d291861e)

Attempted: cargo-update, cargo-download, cargo-vendor, cargo-edit, carnix

The following builds were skipped because they don't evaluate on x86_64-darwin: way-cooler

Partial log (click to expand)
```
checking file src/bin/main.rs
checking file src/main.rs
Building cargo_download (src/main.rs)
Running rustc --crate-name cargo_download src/main.rs --crate-type bin -C opt-level=3 -C codegen-units=1 --out-dir target/bin --emit=dep-info,link -L dependency=target/deps -L native=/nix/store/h2hwz7qdyja3s3fq4rg4qhg3fw7xncs8-rust_miniz-sys-0.1.10/lib/miniz-sys.out -l framework=CoreFoundation -l framework=Security -l static=miniz --extern ansi_term=/nix/store/gn5zn64gb39k3yxja3aykg1k0jd1g6vw-rust_ansi_term-0.9.0/lib/libansi_term-3b418bf8e2.rlib --extern clap=/nix/store/8wj79l8flgahw2gi3rzvfcy0hm66cakq-rust_clap-2.32.0/lib/libclap-16cc62ea49.rlib --extern conv=/nix/store/pil0jf0xbg0m6kzgzlqygq9sd13lnyqz-rust_conv-0.3.3/lib/libconv-68a4c7cbd4.rlib --extern derive_error=/nix/store/pk4bz8p7nskl4vq4g0bn5wlz7ba634fc-rust_derive-error-0.0.3/lib/libderive_error-e590d4d043.dylib --extern exitcode=/nix/store/c5kmrv8142jnzj9dv2bgxws1bbw659bz-rust_exitcode-1.1.2/lib/libexitcode-97efdf7751.rlib --extern flate2=/nix/store/fqd0ab8cd0p77968c7pnax3jbjy9r5xx-rust_flate2-0.2.20/lib/libflate2-d93e97d6f5.rlib --extern isatty=/nix/store/67hl84nzikyp89hjanj2ygx72vcxpm7w-rust_isatty-0.1.8/lib/libisatty-246a278aea.rlib --extern itertools=/nix/store/jhvlm445zmh10br08fzg40wb2236w4s5-rust_itertools-0.6.5/lib/libitertools-dc1fc1b2c2.rlib --extern lazy_static=/nix/store/gx6vqvkngvnm026m0p82rndkzwbm6w77-rust_lazy_static-0.2.11/lib/liblazy_static-b161637761.rlib --extern log=/nix/store/rcaac8cyf5cylrlg5k2k3bbxzrcrlifb-rust_log-0.3.9/lib/liblog-4578398e6a.rlib --extern maplit=/nix/store/jv6zrzzndwfws95yl0c33d5lap59771b-rust_maplit-0.1.6/lib/libmaplit-c2c4a9db69.rlib --extern reqwest=/nix/store/jqnw1yig13qspjm7b0x1yfi5v6fvc4jw-rust_reqwest-0.8.6/lib/libreqwest-c0ed5fc5b0.rlib --extern semver=/nix/store/855dbx8vbg43js4qfzpab92shlwyvq9y-rust_semver-0.9.0/lib/libsemver-796001ebc3.rlib --extern serde_json=/nix/store/r62sma39q2kplyddxf7xh6nv4gaqas3i-rust_serde_json-1.0.24/lib/libserde_json-e04edd2352.rlib --extern slog=/nix/store/p09an9sf2hilki3nlrm60vhym6236rb1-rust_slog-1.7.1/lib/libslog-ae2c60979f.rlib --extern slog_envlogger=/nix/store/429gn6nw6vxyn8kklj8ycdfvspc0nhdc-rust_slog-envlogger-0.5.0/lib/libslog_envlogger-0764403d63.rlib --extern slog_stdlog=/nix/store/f5kb50ghr35paj525nk1n97lfz8zccmr-rust_slog-stdlog-1.1.0/lib/libslog_stdlog-38c94023a3.rlib --extern slog_stream=/nix/store/fhxa9f2rb932ygfp7hf0xdqs6y5paxsq-rust_slog-stream-1.2.1/lib/libslog_stream-1306cf4508.rlib --extern tar=/nix/store/mkc2dg03villvalbymxjf9jikvf085vx-rust_tar-0.4.16/lib/libtar-98b766acc5.rlib --extern time=/nix/store/mj819yn47567g0l5jiaia3gg861dck9d-rust_time-0.1.40/lib/libtime-fed4edec4f.rlib --cap-lints allow -L native=/nix/store/h2hwz7qdyja3s3fq4rg4qhg3fw7xncs8-rust_miniz-sys-0.1.10/lib/miniz-sys.out -l framework=CoreFoundation -l framework=Security -l static=miniz --color always
installing
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/w0xsw6dmhwgwqsk0c3cf1rj85pnjj6sb-rust_cargo-download-0.1.1/lib  /nix/store/w0xsw6dmhwgwqsk0c3cf1rj85pnjj6sb-rust_cargo-download-0.1.1/bin
patching script interpreter paths in /nix/store/w0xsw6dmhwgwqsk0c3cf1rj85pnjj6sb-rust_cargo-download-0.1.1
error: build of '/nix/store/yi284bnj6kb49v9bfdhp9y0kh02hlccx-cargo-update-1.5.2.drv' failed
```
