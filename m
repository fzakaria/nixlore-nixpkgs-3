From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bpftop: bump libbpf-rs to work with libbpf 1.8.0
Date: Tue, 15 Dec 2026 18:10:06 +0000
Message-ID: <602889.patch.33f00235c7c6@nixpkgs.nixlore.dev>
In-Reply-To: <602889@nixpkgs.nixlore.dev>
References: <602889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602889/commits/33f00235c7c6ec972c56ea4d84212a1eb9bac00d
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bp/bpftop/bump-libbpf-rs.patch   | 337 ++++++++++++++++++
 .../fix-build-with-bumped-libbpf-rs.patch     | 160 +++++++++
 pkgs/by-name/bp/bpftop/package.nix            |   7 +-
 3 files changed, 503 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/bp/bpftop/bump-libbpf-rs.patch
 create mode 100644 pkgs/by-name/bp/bpftop/fix-build-with-bumped-libbpf-rs.patch

diff --git a/pkgs/by-name/bp/bpftop/bump-libbpf-rs.patch b/pkgs/by-name/bp/bpftop/bump-libbpf-rs.patch
new file mode 100644
index 000000000000..f2ddf948d9b5
--- /dev/null
+++ b/pkgs/by-name/bp/bpftop/bump-libbpf-rs.patch
@@ -0,0 +1,337 @@
+diff --git a/Cargo.lock b/Cargo.lock
+index 8b0c164..f41ef1b 100644
+--- a/Cargo.lock
++++ b/Cargo.lock
+@@ -17,6 +17,15 @@ version = "0.2.18"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "5c6cb57a04249c6480766f7f7cef5467412af1490f8d1e243141daddada3264f"
+ 
++[[package]]
++name = "android_system_properties"
++version = "0.1.7"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "204ddd8b860c1ff4b89d3cef1d23180caa4d0c34d34c9c2b009bc441ffb94d0f"
++dependencies = [
++ "libc",
++]
++
+ [[package]]
+ name = "anstream"
+ version = "0.6.14"
+@@ -138,7 +147,7 @@ dependencies = [
+  "clap",
+  "crossterm",
+  "libbpf-cargo",
+- "libbpf-rs 0.25.0",
++ "libbpf-rs",
+  "libbpf-sys",
+  "nix",
+  "ratatui",
+@@ -180,16 +189,16 @@ dependencies = [
+ 
+ [[package]]
+ name = "cargo_metadata"
+-version = "0.15.4"
++version = "0.19.2"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "eee4243f1f26fc7a42710e7439c149e2b10b05472f88090acce52632f231a73a"
++checksum = "dd5eb614ed4c27c5d706420e4320fbe3216ab31fa1c33cd8246ac36dae4479ba"
+ dependencies = [
+  "camino",
+  "cargo-platform",
+  "semver",
+  "serde",
+  "serde_json",
+- "thiserror 1.0.69",
++ "thiserror 2.0.18",
+ ]
+ 
+ [[package]]
+@@ -203,9 +212,13 @@ dependencies = [
+ 
+ [[package]]
+ name = "cc"
+-version = "1.1.7"
++version = "1.14.0"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "26a5c3fd7bfa1ce3897a3a3501d362b2d87b7f2583ebcb4a949ec25911025cbc"
++checksum = "e2c83b047f9bcb5587644e37662f4d130495e397921920a78a9f7508bb9f9fc9"
++dependencies = [
++ "find-msvc-tools",
++ "shlex",
++]
+ 
+ [[package]]
+ name = "cfg-if"
+@@ -219,6 +232,17 @@ version = "0.2.1"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "613afe47fcd5fac7ccf1db93babcb082c5994d996f20b8b159f2ad1658eb5724"
+ 
++[[package]]
++name = "chrono"
++version = "0.4.46"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "5431821880927e54cba8ee9780c01a498b96e7ae3e8fc9916bdd85c073c1e8cb"
++dependencies = [
++ "iana-time-zone",
++ "num-traits",
++ "windows-link",
++]
++
+ [[package]]
+ name = "circular-buffer"
+ version = "2.0.1"
+@@ -294,6 +318,12 @@ dependencies = [
+  "unicode-segmentation",
+ ]
+ 
++[[package]]
++name = "core-foundation-sys"
++version = "0.8.7"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "773648b94d0e5d620f64f280777445740e61fe701025087ec8b57f45c791888b"
++
+ [[package]]
+ name = "cpufeatures"
+ version = "0.2.17"
+@@ -464,6 +494,12 @@ dependencies = [
+  "winapi",
+ ]
+ 
++[[package]]
++name = "find-msvc-tools"
++version = "0.1.18"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "4bdf85a5bc8b49a7a104626cda0d7687a65acf630529b5486b88f92a0d1160c1"
++
+ [[package]]
+ name = "finl_unicode"
+ version = "1.4.0"
+@@ -567,6 +603,30 @@ version = "0.4.3"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "7f24254aa9a54b5c858eaee2f5bccdb46aaf0e486a595ed5fd8f86ba55232a70"
+ 
++[[package]]
++name = "iana-time-zone"
++version = "0.1.65"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "e31bc9ad994ba00e440a8aa5c9ef0ec67d5cb5e5cb0cc7f8b744a35b389cc470"
++dependencies = [
++ "android_system_properties",
++ "core-foundation-sys",
++ "iana-time-zone-haiku",
++ "js-sys",
++ "log",
++ "wasm-bindgen",
++ "windows-core",
++]
++
++[[package]]
++name = "iana-time-zone-haiku"
++version = "0.1.2"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "f31827a206f56af32e590ba56d5d2d085f558508192593743f16b2306495269f"
++dependencies = [
++ "cc",
++]
++
+ [[package]]
+ name = "id-arena"
+ version = "2.3.0"
+@@ -663,39 +723,27 @@ checksum = "09edd9e8b54e49e587e4f6295a7d29c3ea94d469cb40ab8ca70b288248a81db2"
+ 
+ [[package]]
+ name = "libbpf-cargo"
+-version = "0.24.4"
++version = "0.28.0"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "e42b7b9b2836b25dd7a0e5ff3c2ec0e029a99b3025bfbef0202b55875654b45b"
++checksum = "ffcb63bd55f0bed2f07ace77f8f85042ca7c8b01504dc42b055da3dda8ff6fe8"
+ dependencies = [
+  "anyhow",
+  "cargo_metadata",
+  "clap",
+- "libbpf-rs 0.24.4",
++ "libbpf-rs",
+  "memmap2",
+- "regex",
+- "semver",
+  "serde",
+  "serde_json",
+  "tempfile",
++ "tracing",
++ "tracing-subscriber",
+ ]
+ 
+ [[package]]
+ name = "libbpf-rs"
+-version = "0.24.4"
++version = "0.28.0"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "d51b943363864472bf306570a7076cbfa84571a403b98f59d18af4c4135271ca"
+-dependencies = [
+- "bitflags 2.11.0",
+- "libbpf-sys",
+- "libc",
+- "vsprintf",
+-]
+-
+-[[package]]
+-name = "libbpf-rs"
+-version = "0.25.0"
+-source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "e23d252d93e246c8787198369f06806c99c5077b5295be29505295f4e5426dc4"
++checksum = "9da48d85cce7ed37ef69a6d0d1586269c1b4cb5ab95db383054d40fd765285c1"
+ dependencies = [
+  "bitflags 2.11.0",
+  "libbpf-sys",
+@@ -705,13 +753,11 @@ dependencies = [
+ 
+ [[package]]
+ name = "libbpf-sys"
+-version = "1.5.0+v1.5.0"
++version = "2.0.0+v1.8.0"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "2d8306b516a70a129cb6afed17c1e51e162d35aadfcc6339364addcebe32de90"
++checksum = "3eb44a2e2d6aed9e366ebb27d1a2f230d61b4776795923b9aa05b0f699108fec"
+ dependencies = [
+  "cc",
+- "nix",
+- "pkg-config",
+ ]
+ 
+ [[package]]
+@@ -790,9 +836,9 @@ checksum = "6c8640c5d730cb13ebd907d8d04b52f55ac9a2eec55b440c8892f40d56c76c1d"
+ 
+ [[package]]
+ name = "memmap2"
+-version = "0.5.10"
++version = "0.9.12"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "83faa42c0a078c393f6b29d5db232d8be22776a891f8f56e5284faee4a20b327"
++checksum = "6b0ca1155a9ecc25aa12e8313a119f32edf0255fea2f44839c4ac0a12b2ac157"
+ dependencies = [
+  "libc",
+ ]
+@@ -1037,12 +1083,6 @@ version = "0.2.14"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "bda66fc9667c18cb2758a2ac84d1167245054bcf85d5d1aaa6923f45801bdd02"
+ 
+-[[package]]
+-name = "pkg-config"
+-version = "0.3.30"
+-source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "d231b230927b5e4ad203db57bbcbee2802f6bce620b1e4a9024a07d94e2907ec"
+-
+ [[package]]
+ name = "portable-atomic"
+ version = "1.13.1"
+@@ -1357,6 +1397,12 @@ dependencies = [
+  "lazy_static",
+ ]
+ 
++[[package]]
++name = "shlex"
++version = "2.0.1"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "f8fadd59c855ef2080decdef8ff161eb6661b86933c9d82e5ba29dc602a55aba"
++
+ [[package]]
+ name = "signal-hook"
+ version = "0.3.17"
+@@ -1660,6 +1706,7 @@ version = "0.3.20"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "2054a14f5307d601f88daf0553e1cbf472acc4f2c51afab632431cdcd72124d5"
+ dependencies = [
++ "chrono",
+  "nu-ansi-term",
+  "sharded-slab",
+  "smallvec",
+@@ -1971,6 +2018,65 @@ version = "0.4.0"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "712e227841d057c1ee1cd2fb22fa7e5a5461ae8e48fa2ca79ec42cfc1931183f"
+ 
++[[package]]
++name = "windows-core"
++version = "0.62.2"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "b8e83a14d34d0623b51dce9581199302a221863196a1dde71a7663a4c2be9deb"
++dependencies = [
++ "windows-implement",
++ "windows-interface",
++ "windows-link",
++ "windows-result",
++ "windows-strings",
++]
++
++[[package]]
++name = "windows-implement"
++version = "0.60.2"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "053e2e040ab57b9dc951b72c264860db7eb3b0200ba345b4e4c3b14f67855ddf"
++dependencies = [
++ "proc-macro2",
++ "quote",
++ "syn 2.0.106",
++]
++
++[[package]]
++name = "windows-interface"
++version = "0.59.3"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "3f316c4a2570ba26bbec722032c4099d8c8bc095efccdc15688708623367e358"
++dependencies = [
++ "proc-macro2",
++ "quote",
++ "syn 2.0.106",
++]
++
++[[package]]
++name = "windows-link"
++version = "0.2.1"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "f0805222e57f7521d6a62e36fa9163bc891acd422f971defe97d64e70d0a4fe5"
++
++[[package]]
++name = "windows-result"
++version = "0.4.1"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "7781fa89eaf60850ac3d2da7af8e5242a5ea78d1a11c49bf2910bb5a73853eb5"
++dependencies = [
++ "windows-link",
++]
++
++[[package]]
++name = "windows-strings"
++version = "0.5.1"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "7837d08f69c77cf6b07689544538e017c1bfcf57e34b4c0ff58e6c2cd3b37091"
++dependencies = [
++ "windows-link",
++]
++
+ [[package]]
+ name = "windows-sys"
+ version = "0.52.0"
+diff --git a/Cargo.toml b/Cargo.toml
+index 1a2bddd..e19c7ea 100644
+--- a/Cargo.toml
++++ b/Cargo.toml
+@@ -7,14 +7,14 @@ license = "Apache-2.0"
+ authors = ["Jose Fernandez <me@jrfernandez.com>"]
+ 
+ [build-dependencies]
+-libbpf-cargo = "0.24.4"
++libbpf-cargo = "0.28.0"
+ 
+ [dependencies]
+ tracing = "0.1.41"
+ tracing-subscriber = "0.3.20"
+ tracing-journald = "0.3.1"
+-libbpf-rs = "0.25.0"
+-libbpf-sys = "1.5.0"
++libbpf-rs = "0.28.0"
++libbpf-sys = "2.0.0"
+ crossterm = "0.29.0"
+ anyhow = "1.0.99"
+ ratatui = { version = "0.30.0", default-features = false, features = ['crossterm'] }
diff --git a/pkgs/by-name/bp/bpftop/fix-build-with-bumped-libbpf-rs.patch b/pkgs/by-name/bp/bpftop/fix-build-with-bumped-libbpf-rs.patch
new file mode 100644
index 000000000000..f83e32556372
--- /dev/null
+++ b/pkgs/by-name/bp/bpftop/fix-build-with-bumped-libbpf-rs.patch
@@ -0,0 +1,160 @@
+diff --git a/src/app.rs b/src/app.rs
+index 56ab0a6..4410629 100755
+--- a/src/app.rs
++++ b/src/app.rs
+@@ -179,10 +179,7 @@ impl App {
+             for prog in iter {
+                 let instant = Instant::now();
+ 
+-                let prog_name = match prog.name.to_str() {
+-                    Ok(name) => name.to_string(),
+-                    Err(_) => continue,
+-                };
++                let prog_name = prog.name.to_string_lossy().to_string();
+ 
+                 if prog_name.is_empty() {
+                     continue;
+diff --git a/src/bpf_attachment.rs b/src/bpf_attachment.rs
+index f7779a5..e382113 100644
+--- a/src/bpf_attachment.rs
++++ b/src/bpf_attachment.rs
+@@ -47,11 +47,11 @@ fn render_bpf_link<'a>(link: LinkInfo) -> Line<'a> {
+     let link_type = link_type_as_str(&link.info);
+     let metadata = match link.info {
+         RawTracepoint(info) => {
+-            let RawTracepointLinkInfo { name } = info;
++            let RawTracepointLinkInfo { name, .. } = info;
+             format!(" {}", name)
+         }
+         Tracing(info) => {
+-            let TracingLinkInfo { attach_type } = info;
++            let TracingLinkInfo { attach_type, .. } = info;
+             let attach = attach_type_as_str(&attach_type);
+ 
+             format!(" {}", attach)
+@@ -60,26 +60,27 @@ fn render_bpf_link<'a>(link: LinkInfo) -> Line<'a> {
+             let CgroupLinkInfo {
+                 cgroup_id,
+                 attach_type,
++                ..
+             } = info;
+             let attach = attach_type_as_str(&attach_type);
+ 
+             format!(" {} CgroupId({})", attach, cgroup_id)
+         }
+-        Iter => "".into(),
++        Iter(_) => "".into(),
+         NetNs(info) => {
+-            let NetNsLinkInfo { ino, attach_type } = info;
++            let NetNsLinkInfo { ino, attach_type, .. } = info;
+             let attach = attach_type_as_str(&attach_type);
+ 
+             format!(" {} Inode({})", attach, ino)
+         }
+         Xdp(info) => {
+-            let XdpLinkInfo { ifindex } = info;
++            let XdpLinkInfo { ifindex, .. } = info;
+             let ifname_cstr = if_indextoname(ifindex).unwrap_or_default();
+ 
+             format!(" {}({})", ifname_cstr.to_string_lossy(), ifindex)
+         }
+         StructOps(info) => {
+-            let StructOpsLinkInfo { map_id } = info;
++            let StructOpsLinkInfo { map_id, .. } = info;
+             format!(" MapId({})", map_id)
+         }
+         Netfilter(info) => {
+@@ -88,6 +89,7 @@ fn render_bpf_link<'a>(link: LinkInfo) -> Line<'a> {
+                 hooknum,
+                 priority,
+                 flags,
++                ..
+             } = info;
+             let nf_proto = match protocol_family as i32 {
+                 libbpf_rs::NFPROTO_IPV4 => "IPv4",
+@@ -118,6 +120,7 @@ fn render_bpf_link<'a>(link: LinkInfo) -> Line<'a> {
+                 count,
+                 flags,
+                 missed,
++                ..
+             } = info;
+             let ret_probe = if flags & libbpf_sys::BPF_F_KPROBE_MULTI_RETURN != 0 {
+                 "Return"
+@@ -143,6 +146,7 @@ fn render_bpf_link<'a>(link: LinkInfo) -> Line<'a> {
+             let TcxLinkInfo {
+                 ifindex,
+                 attach_type,
++                ..
+             } = info;
+             let ifname_cstr = if_indextoname(ifindex).unwrap_or_default();
+             let attach = attach_type_as_str(&attach_type);
+@@ -153,6 +157,7 @@ fn render_bpf_link<'a>(link: LinkInfo) -> Line<'a> {
+             let NetkitLinkInfo {
+                 ifindex,
+                 attach_type,
++                ..
+             } = info;
+             let ifname_cstr = if_indextoname(ifindex).unwrap_or_default();
+             let attach = attach_type_as_str(&attach_type);
+@@ -163,12 +168,13 @@ fn render_bpf_link<'a>(link: LinkInfo) -> Line<'a> {
+             let SockMapLinkInfo {
+                 map_id,
+                 attach_type,
++                ..
+             } = info;
+             let attach = attach_type_as_str(&attach_type);
+ 
+             format!(" MapId({}) {}", map_id, attach)
+         }
+-        PerfEvent => "".into(),
++        PerfEvent(_) => "".into(),
+         Unknown => "".into(),
+     };
+ 
+diff --git a/src/helpers.rs b/src/helpers.rs
+index fbdda0e..2bed35a 100644
+--- a/src/helpers.rs
++++ b/src/helpers.rs
+@@ -85,7 +85,7 @@ pub(crate) fn link_type_as_str(link_type: &LinkTypeInfo) -> &'static str {
+         LinkTypeInfo::RawTracepoint(_) => "RawTracepoint",
+         LinkTypeInfo::Tracing(_) => "Tracing",
+         LinkTypeInfo::Cgroup(_) => "Cgroup",
+-        LinkTypeInfo::Iter => "Iter",
++        LinkTypeInfo::Iter(_) => "Iter",
+         LinkTypeInfo::NetNs(_) => "NetNs",
+         LinkTypeInfo::Xdp(_) => "Xdp",
+         LinkTypeInfo::StructOps(_) => "StructOps",
+@@ -95,7 +95,7 @@ pub(crate) fn link_type_as_str(link_type: &LinkTypeInfo) -> &'static str {
+         LinkTypeInfo::Tcx(_) => "Tcx",
+         LinkTypeInfo::Netkit(_) => "Netkit",
+         LinkTypeInfo::SockMap(_) => "SockMap",
+-        LinkTypeInfo::PerfEvent => "PerfEvent",
++        LinkTypeInfo::PerfEvent(_) => "PerfEvent",
+         _ => "Unknown",
+     }
+ }
+@@ -165,7 +165,10 @@ pub(crate) fn attach_type_as_str(attach_type: &ProgramAttachType) -> &'static st
+ 
+ #[cfg(test)]
+ mod tests {
+-    use super::*;
++
++use super::*;
++
++use libbpf_rs::query::{IterLinkInfo, IterType};
+ 
+     #[test]
+     fn test_round_to_first_non_zero() {
+@@ -182,7 +185,11 @@ mod tests {
+ 
+     #[test]
+     fn test_link_type_to_string() {
+-        let str = link_type_as_str(&LinkTypeInfo::Iter);
++        let str = link_type_as_str(&LinkTypeInfo::Iter(IterLinkInfo {
++            target_name: "".into(),
++            iter_type: IterType::Unknown,
++            _non_exhaustive: (),
++        }));
+         assert_eq!(str, "Iter");
+     }
+ 
diff --git a/pkgs/by-name/bp/bpftop/package.nix b/pkgs/by-name/bp/bpftop/package.nix
index 4954acf22804..100de7e1f54e 100644
--- a/pkgs/by-name/bp/bpftop/package.nix
+++ b/pkgs/by-name/bp/bpftop/package.nix
@@ -19,7 +19,12 @@ rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } (finalAttrs: {
     hash = "sha256-nflwQhUIOD5GNWvFKt9aU6j9xkKhtzub5IsDGQvZkTo=";
   };
 
-  cargoHash = "sha256-kh/ZS1P2o7AGPkjFpqyJCeLj91H13SNPFcTBOFHvoZ8=";
+  cargoHash = "sha256-NODivmzVH1xqBnxbTeZPlAIqafnOk165aY/QejKC73E=";
+
+  cargoPatches = [
+    ./bump-libbpf-rs.patch
+    ./fix-build-with-bumped-libbpf-rs.patch
+  ];
 
   buildInputs = [
     elfutils
