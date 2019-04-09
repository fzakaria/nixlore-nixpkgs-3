From: =?utf-8?q?Pierre-=C3=89tienne_Meunier?= <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] SVGTikz: Init at 0.2
Date: Tue, 09 Apr 2019 10:49:01 +0000
Message-ID: <59207.patch.fcff67a5ad60@nixpkgs.nixlore.dev>
In-Reply-To: <59207@nixpkgs.nixlore.dev>
References: <59207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59207/commits/fcff67a5ad60802934e8b77873075e27fd39b016
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/crates-io.nix | 552 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |   2 +
 2 files changed, 554 insertions(+)

diff --git a/pkgs/build-support/rust/crates-io.nix b/pkgs/build-support/rust/crates-io.nix
index 2475a62a3cd7..aa4285e49773 100644
--- a/pkgs/build-support/rust/crates-io.nix
+++ b/pkgs/build-support/rust/crates-io.nix
@@ -50,6 +50,41 @@ rec {
   ];
 
 
+# end
+# aho-corasick-0.7.3
+
+  crates.aho_corasick."0.7.3" = deps: { features?(features_."aho_corasick"."0.7.3" deps {}) }: buildRustCrate {
+    crateName = "aho-corasick";
+    version = "0.7.3";
+    description = "Fast multiple substring searching.";
+    authors = [ "Andrew Gallant <jamslam@gmail.com>" ];
+    sha256 = "0dn42fbdms4brigqphxrvzbjd1s4knyjlzky30kgvpnrcl4sqqdv";
+    libName = "aho_corasick";
+    dependencies = mapFeatures features ([
+      (crates."memchr"."${deps."aho_corasick"."0.7.3"."memchr"}" deps)
+    ]);
+    features = mkFeatures (features."aho_corasick"."0.7.3" or {});
+  };
+  features_."aho_corasick"."0.7.3" = deps: f: updateFeatures f (rec {
+    aho_corasick = fold recursiveUpdate {} [
+      { "0.7.3"."std" =
+        (f.aho_corasick."0.7.3"."std" or false) ||
+        (f.aho_corasick."0.7.3"."default" or false) ||
+        (aho_corasick."0.7.3"."default" or false); }
+      { "0.7.3".default = (f.aho_corasick."0.7.3".default or true); }
+    ];
+    memchr = fold recursiveUpdate {} [
+      { "${deps.aho_corasick."0.7.3".memchr}"."use_std" =
+        (f.memchr."${deps.aho_corasick."0.7.3".memchr}"."use_std" or false) ||
+        (aho_corasick."0.7.3"."std" or false) ||
+        (f."aho_corasick"."0.7.3"."std" or false); }
+      { "${deps.aho_corasick."0.7.3".memchr}".default = (f.memchr."${deps.aho_corasick."0.7.3".memchr}".default or false); }
+    ];
+  }) [
+    (features_.memchr."${deps."aho_corasick"."0.7.3"."memchr"}" deps)
+  ];
+
+
 # end
 # ansi_term-0.11.0
 
@@ -336,6 +371,122 @@ rec {
   ];
 
 
+# end
+# backtrace-0.3.15
+
+  crates.backtrace."0.3.15" = deps: { features?(features_."backtrace"."0.3.15" deps {}) }: buildRustCrate {
+    crateName = "backtrace";
+    version = "0.3.15";
+    description = "A library to acquire a stack trace (backtrace) at runtime in a Rust program.\n";
+    authors = [ "Alex Crichton <alex@alexcrichton.com>" "The Rust Project Developers" ];
+    sha256 = "0qgbc07aq9kfixv29s60xx666lmdpgmf27a78fwjlhnfzhqvkn0p";
+    dependencies = mapFeatures features ([
+      (crates."cfg_if"."${deps."backtrace"."0.3.15"."cfg_if"}" deps)
+      (crates."rustc_demangle"."${deps."backtrace"."0.3.15"."rustc_demangle"}" deps)
+    ])
+      ++ (if (kernel == "linux" || kernel == "darwin") && !(kernel == "fuchsia") && !(kernel == "emscripten") && !(kernel == "darwin") && !(kernel == "ios") then mapFeatures features ([
+    ]
+      ++ (if features.backtrace."0.3.15".backtrace-sys or false then [ (crates.backtrace_sys."${deps."backtrace"."0.3.15".backtrace_sys}" deps) ] else [])) else [])
+      ++ (if (kernel == "linux" || kernel == "darwin") || abi == "sgx" then mapFeatures features ([
+      (crates."libc"."${deps."backtrace"."0.3.15"."libc"}" deps)
+    ]) else [])
+      ++ (if kernel == "windows" then mapFeatures features ([
+      (crates."winapi"."${deps."backtrace"."0.3.15"."winapi"}" deps)
+    ]) else []);
+
+    buildDependencies = mapFeatures features ([
+      (crates."autocfg"."${deps."backtrace"."0.3.15"."autocfg"}" deps)
+    ]);
+    features = mkFeatures (features."backtrace"."0.3.15" or {});
+  };
+  features_."backtrace"."0.3.15" = deps: f: updateFeatures f (rec {
+    autocfg."${deps.backtrace."0.3.15".autocfg}".default = true;
+    backtrace = fold recursiveUpdate {} [
+      { "0.3.15"."addr2line" =
+        (f.backtrace."0.3.15"."addr2line" or false) ||
+        (f.backtrace."0.3.15"."gimli-symbolize" or false) ||
+        (backtrace."0.3.15"."gimli-symbolize" or false); }
+      { "0.3.15"."backtrace-sys" =
+        (f.backtrace."0.3.15"."backtrace-sys" or false) ||
+        (f.backtrace."0.3.15"."libbacktrace" or false) ||
+        (backtrace."0.3.15"."libbacktrace" or false); }
+      { "0.3.15"."coresymbolication" =
+        (f.backtrace."0.3.15"."coresymbolication" or false) ||
+        (f.backtrace."0.3.15"."default" or false) ||
+        (backtrace."0.3.15"."default" or false); }
+      { "0.3.15"."dbghelp" =
+        (f.backtrace."0.3.15"."dbghelp" or false) ||
+        (f.backtrace."0.3.15"."default" or false) ||
+        (backtrace."0.3.15"."default" or false); }
+      { "0.3.15"."dladdr" =
+        (f.backtrace."0.3.15"."dladdr" or false) ||
+        (f.backtrace."0.3.15"."default" or false) ||
+        (backtrace."0.3.15"."default" or false); }
+      { "0.3.15"."findshlibs" =
+        (f.backtrace."0.3.15"."findshlibs" or false) ||
+        (f.backtrace."0.3.15"."gimli-symbolize" or false) ||
+        (backtrace."0.3.15"."gimli-symbolize" or false); }
+      { "0.3.15"."gimli" =
+        (f.backtrace."0.3.15"."gimli" or false) ||
+        (f.backtrace."0.3.15"."gimli-symbolize" or false) ||
+        (backtrace."0.3.15"."gimli-symbolize" or false); }
+      { "0.3.15"."libbacktrace" =
+        (f.backtrace."0.3.15"."libbacktrace" or false) ||
+        (f.backtrace."0.3.15"."default" or false) ||
+        (backtrace."0.3.15"."default" or false); }
+      { "0.3.15"."libunwind" =
+        (f.backtrace."0.3.15"."libunwind" or false) ||
+        (f.backtrace."0.3.15"."default" or false) ||
+        (backtrace."0.3.15"."default" or false); }
+      { "0.3.15"."memmap" =
+        (f.backtrace."0.3.15"."memmap" or false) ||
+        (f.backtrace."0.3.15"."gimli-symbolize" or false) ||
+        (backtrace."0.3.15"."gimli-symbolize" or false); }
+      { "0.3.15"."object" =
+        (f.backtrace."0.3.15"."object" or false) ||
+        (f.backtrace."0.3.15"."gimli-symbolize" or false) ||
+        (backtrace."0.3.15"."gimli-symbolize" or false); }
+      { "0.3.15"."rustc-serialize" =
+        (f.backtrace."0.3.15"."rustc-serialize" or false) ||
+        (f.backtrace."0.3.15"."serialize-rustc" or false) ||
+        (backtrace."0.3.15"."serialize-rustc" or false); }
+      { "0.3.15"."serde" =
+        (f.backtrace."0.3.15"."serde" or false) ||
+        (f.backtrace."0.3.15"."serialize-serde" or false) ||
+        (backtrace."0.3.15"."serialize-serde" or false); }
+      { "0.3.15"."serde_derive" =
+        (f.backtrace."0.3.15"."serde_derive" or false) ||
+        (f.backtrace."0.3.15"."serialize-serde" or false) ||
+        (backtrace."0.3.15"."serialize-serde" or false); }
+      { "0.3.15"."std" =
+        (f.backtrace."0.3.15"."std" or false) ||
+        (f.backtrace."0.3.15"."default" or false) ||
+        (backtrace."0.3.15"."default" or false) ||
+        (f.backtrace."0.3.15"."libbacktrace" or false) ||
+        (backtrace."0.3.15"."libbacktrace" or false); }
+      { "0.3.15".default = (f.backtrace."0.3.15".default or true); }
+    ];
+    backtrace_sys."${deps.backtrace."0.3.15".backtrace_sys}".default = true;
+    cfg_if."${deps.backtrace."0.3.15".cfg_if}".default = true;
+    libc."${deps.backtrace."0.3.15".libc}".default = (f.libc."${deps.backtrace."0.3.15".libc}".default or false);
+    rustc_demangle."${deps.backtrace."0.3.15".rustc_demangle}".default = true;
+    winapi = fold recursiveUpdate {} [
+      { "${deps.backtrace."0.3.15".winapi}"."dbghelp" = true; }
+      { "${deps.backtrace."0.3.15".winapi}"."minwindef" = true; }
+      { "${deps.backtrace."0.3.15".winapi}"."processthreadsapi" = true; }
+      { "${deps.backtrace."0.3.15".winapi}"."winnt" = true; }
+      { "${deps.backtrace."0.3.15".winapi}".default = true; }
+    ];
+  }) [
+    (features_.cfg_if."${deps."backtrace"."0.3.15"."cfg_if"}" deps)
+    (features_.rustc_demangle."${deps."backtrace"."0.3.15"."rustc_demangle"}" deps)
+    (features_.autocfg."${deps."backtrace"."0.3.15"."autocfg"}" deps)
+    (features_.backtrace_sys."${deps."backtrace"."0.3.15"."backtrace_sys"}" deps)
+    (features_.libc."${deps."backtrace"."0.3.15"."libc"}" deps)
+    (features_.winapi."${deps."backtrace"."0.3.15"."winapi"}" deps)
+  ];
+
+
 # end
 # backtrace-0.3.9
 
@@ -845,6 +996,30 @@ rec {
   }) [];
 
 
+# end
+# cc-1.0.35
+
+  crates.cc."1.0.35" = deps: { features?(features_."cc"."1.0.35" deps {}) }: buildRustCrate {
+    crateName = "cc";
+    version = "1.0.35";
+    description = "A build-time dependency for Cargo build scripts to assist in invoking the native\nC compiler to compile native C code into a static archive to be linked into Rust\ncode.\n";
+    authors = [ "Alex Crichton <alex@alexcrichton.com>" ];
+    sha256 = "0dq3d2hgc5r14lk97ajj4mw30fibznjzrl9w745fqhwnq51jp7dj";
+    dependencies = mapFeatures features ([
+]);
+    features = mkFeatures (features."cc"."1.0.35" or {});
+  };
+  features_."cc"."1.0.35" = deps: f: updateFeatures f (rec {
+    cc = fold recursiveUpdate {} [
+      { "1.0.35"."rayon" =
+        (f.cc."1.0.35"."rayon" or false) ||
+        (f.cc."1.0.35"."parallel" or false) ||
+        (cc."1.0.35"."parallel" or false); }
+      { "1.0.35".default = (f.cc."1.0.35".default or true); }
+    ];
+  }) [];
+
+
 # end
 # cfg-if-0.1.6
 
@@ -963,6 +1138,96 @@ rec {
   ];
 
 
+# end
+# clap-2.33.0
+
+  crates.clap."2.33.0" = deps: { features?(features_."clap"."2.33.0" deps {}) }: buildRustCrate {
+    crateName = "clap";
+    version = "2.33.0";
+    description = "A simple to use, efficient, and full-featured Command Line Argument Parser\n";
+    authors = [ "Kevin K. <kbknapp@gmail.com>" ];
+    sha256 = "054n9ngh6pkknpmd4acgdsp40iw6f5jzq8a4h2b76gnbvk6p5xjh";
+    dependencies = mapFeatures features ([
+      (crates."bitflags"."${deps."clap"."2.33.0"."bitflags"}" deps)
+      (crates."textwrap"."${deps."clap"."2.33.0"."textwrap"}" deps)
+      (crates."unicode_width"."${deps."clap"."2.33.0"."unicode_width"}" deps)
+    ]
+      ++ (if features.clap."2.33.0".atty or false then [ (crates.atty."${deps."clap"."2.33.0".atty}" deps) ] else [])
+      ++ (if features.clap."2.33.0".strsim or false then [ (crates.strsim."${deps."clap"."2.33.0".strsim}" deps) ] else [])
+      ++ (if features.clap."2.33.0".vec_map or false then [ (crates.vec_map."${deps."clap"."2.33.0".vec_map}" deps) ] else []))
+      ++ (if !(kernel == "windows") then mapFeatures features ([
+    ]
+      ++ (if features.clap."2.33.0".ansi_term or false then [ (crates.ansi_term."${deps."clap"."2.33.0".ansi_term}" deps) ] else [])) else []);
+    features = mkFeatures (features."clap"."2.33.0" or {});
+  };
+  features_."clap"."2.33.0" = deps: f: updateFeatures f (rec {
+    ansi_term."${deps.clap."2.33.0".ansi_term}".default = true;
+    atty."${deps.clap."2.33.0".atty}".default = true;
+    bitflags."${deps.clap."2.33.0".bitflags}".default = true;
+    clap = fold recursiveUpdate {} [
+      { "2.33.0"."ansi_term" =
+        (f.clap."2.33.0"."ansi_term" or false) ||
+        (f.clap."2.33.0"."color" or false) ||
+        (clap."2.33.0"."color" or false); }
+      { "2.33.0"."atty" =
+        (f.clap."2.33.0"."atty" or false) ||
+        (f.clap."2.33.0"."color" or false) ||
+        (clap."2.33.0"."color" or false); }
+      { "2.33.0"."clippy" =
+        (f.clap."2.33.0"."clippy" or false) ||
+        (f.clap."2.33.0"."lints" or false) ||
+        (clap."2.33.0"."lints" or false); }
+      { "2.33.0"."color" =
+        (f.clap."2.33.0"."color" or false) ||
+        (f.clap."2.33.0"."default" or false) ||
+        (clap."2.33.0"."default" or false); }
+      { "2.33.0"."strsim" =
+        (f.clap."2.33.0"."strsim" or false) ||
+        (f.clap."2.33.0"."suggestions" or false) ||
+        (clap."2.33.0"."suggestions" or false); }
+      { "2.33.0"."suggestions" =
+        (f.clap."2.33.0"."suggestions" or false) ||
+        (f.clap."2.33.0"."default" or false) ||
+        (clap."2.33.0"."default" or false); }
+      { "2.33.0"."term_size" =
+        (f.clap."2.33.0"."term_size" or false) ||
+        (f.clap."2.33.0"."wrap_help" or false) ||
+        (clap."2.33.0"."wrap_help" or false); }
+      { "2.33.0"."vec_map" =
+        (f.clap."2.33.0"."vec_map" or false) ||
+        (f.clap."2.33.0"."default" or false) ||
+        (clap."2.33.0"."default" or false); }
+      { "2.33.0"."yaml" =
+        (f.clap."2.33.0"."yaml" or false) ||
+        (f.clap."2.33.0"."doc" or false) ||
+        (clap."2.33.0"."doc" or false); }
+      { "2.33.0"."yaml-rust" =
+        (f.clap."2.33.0"."yaml-rust" or false) ||
+        (f.clap."2.33.0"."yaml" or false) ||
+        (clap."2.33.0"."yaml" or false); }
+      { "2.33.0".default = (f.clap."2.33.0".default or true); }
+    ];
+    strsim."${deps.clap."2.33.0".strsim}".default = true;
+    textwrap = fold recursiveUpdate {} [
+      { "${deps.clap."2.33.0".textwrap}"."term_size" =
+        (f.textwrap."${deps.clap."2.33.0".textwrap}"."term_size" or false) ||
+        (clap."2.33.0"."wrap_help" or false) ||
+        (f."clap"."2.33.0"."wrap_help" or false); }
+      { "${deps.clap."2.33.0".textwrap}".default = true; }
+    ];
+    unicode_width."${deps.clap."2.33.0".unicode_width}".default = true;
+    vec_map."${deps.clap."2.33.0".vec_map}".default = true;
+  }) [
+    (features_.atty."${deps."clap"."2.33.0"."atty"}" deps)
+    (features_.bitflags."${deps."clap"."2.33.0"."bitflags"}" deps)
+    (features_.strsim."${deps."clap"."2.33.0"."strsim"}" deps)
+    (features_.textwrap."${deps."clap"."2.33.0"."textwrap"}" deps)
+    (features_.unicode_width."${deps."clap"."2.33.0"."unicode_width"}" deps)
+    (features_.vec_map."${deps."clap"."2.33.0"."vec_map"}" deps)
+    (features_.ansi_term."${deps."clap"."2.33.0"."ansi_term"}" deps)
+  ];
+
+
 # end
 # cloudabi-0.0.3
 
@@ -1459,6 +1724,22 @@ rec {
   }) [];
 
 
+# end
+# hex-0.3.2
+
+  crates.hex."0.3.2" = deps: { features?(features_."hex"."0.3.2" deps {}) }: buildRustCrate {
+    crateName = "hex";
+    version = "0.3.2";
+    description = "Encoding and decoding data into/from hexadecimal representation.";
+    authors = [ "KokaKiwi <kokakiwi@kokakiwi.net>" ];
+    sha256 = "0hs0xfb4x67y4ss9mmbjmibkwakbn3xf23i21m409bw2zqk9b6kz";
+    features = mkFeatures (features."hex"."0.3.2" or {});
+  };
+  features_."hex"."0.3.2" = deps: f: updateFeatures f (rec {
+    hex."0.3.2".default = (f.hex."0.3.2".default or true);
+  }) [];
+
+
 # end
 # humantime-1.1.1
 
@@ -1717,6 +1998,39 @@ rec {
   }) [];
 
 
+# end
+# libc-0.2.51
+
+  crates.libc."0.2.51" = deps: { features?(features_."libc"."0.2.51" deps {}) }: buildRustCrate {
+    crateName = "libc";
+    version = "0.2.51";
+    description = "Raw FFI bindings to platform libraries like libc.\n";
+    authors = [ "The Rust Project Developers" ];
+    sha256 = "1lzavxj1ymm7vghs6nmzq9shprdlqby73py9k30gwvv0dwy365cv";
+    build = "build.rs";
+    dependencies = mapFeatures features ([
+]);
+    features = mkFeatures (features."libc"."0.2.51" or {});
+  };
+  features_."libc"."0.2.51" = deps: f: updateFeatures f (rec {
+    libc = fold recursiveUpdate {} [
+      { "0.2.51"."align" =
+        (f.libc."0.2.51"."align" or false) ||
+        (f.libc."0.2.51"."rustc-dep-of-std" or false) ||
+        (libc."0.2.51"."rustc-dep-of-std" or false); }
+      { "0.2.51"."rustc-std-workspace-core" =
+        (f.libc."0.2.51"."rustc-std-workspace-core" or false) ||
+        (f.libc."0.2.51"."rustc-dep-of-std" or false) ||
+        (libc."0.2.51"."rustc-dep-of-std" or false); }
+      { "0.2.51"."use_std" =
+        (f.libc."0.2.51"."use_std" or false) ||
+        (f.libc."0.2.51"."default" or false) ||
+        (libc."0.2.51"."default" or false); }
+      { "0.2.51".default = (f.libc."0.2.51".default or true); }
+    ];
+  }) [];
+
+
 # end
 # log-0.4.5
 
@@ -2447,6 +2761,22 @@ rec {
   }) [];
 
 
+# end
+# redox_syscall-0.1.52
+
+  crates.redox_syscall."0.1.52" = deps: { features?(features_."redox_syscall"."0.1.52" deps {}) }: buildRustCrate {
+    crateName = "redox_syscall";
+    version = "0.1.52";
+    description = "A Rust library to access raw Redox system calls";
+    authors = [ "Jeremy Soller <jackpot51@gmail.com>" ];
+    sha256 = "10jw3jq0m7krrpi1nlqnhhv5g2cafi7qrwd9j0hwabn153z4mdkc";
+    libName = "syscall";
+  };
+  features_."redox_syscall"."0.1.52" = deps: f: updateFeatures f (rec {
+    redox_syscall."0.1.52".default = (f.redox_syscall."0.1.52".default or true);
+  }) [];
+
+
 # end
 # redox_termios-0.1.1
 
@@ -2614,6 +2944,50 @@ rec {
   ];
 
 
+# end
+# regex-1.1.5
+
+  crates.regex."1.1.5" = deps: { features?(features_."regex"."1.1.5" deps {}) }: buildRustCrate {
+    crateName = "regex";
+    version = "1.1.5";
+    description = "An implementation of regular expressions for Rust. This implementation uses\nfinite automata and guarantees linear time matching on all inputs.\n";
+    authors = [ "The Rust Project Developers" ];
+    sha256 = "0r2y4pmg2089qfi65cgzx49zsw4ncrlxnhalq21gv3v73bz5i3j8";
+    dependencies = mapFeatures features ([
+      (crates."aho_corasick"."${deps."regex"."1.1.5"."aho_corasick"}" deps)
+      (crates."memchr"."${deps."regex"."1.1.5"."memchr"}" deps)
+      (crates."regex_syntax"."${deps."regex"."1.1.5"."regex_syntax"}" deps)
+      (crates."thread_local"."${deps."regex"."1.1.5"."thread_local"}" deps)
+      (crates."utf8_ranges"."${deps."regex"."1.1.5"."utf8_ranges"}" deps)
+    ]);
+    features = mkFeatures (features."regex"."1.1.5" or {});
+  };
+  features_."regex"."1.1.5" = deps: f: updateFeatures f (rec {
+    aho_corasick."${deps.regex."1.1.5".aho_corasick}".default = true;
+    memchr."${deps.regex."1.1.5".memchr}".default = true;
+    regex = fold recursiveUpdate {} [
+      { "1.1.5"."pattern" =
+        (f.regex."1.1.5"."pattern" or false) ||
+        (f.regex."1.1.5"."unstable" or false) ||
+        (regex."1.1.5"."unstable" or false); }
+      { "1.1.5"."use_std" =
+        (f.regex."1.1.5"."use_std" or false) ||
+        (f.regex."1.1.5"."default" or false) ||
+        (regex."1.1.5"."default" or false); }
+      { "1.1.5".default = (f.regex."1.1.5".default or true); }
+    ];
+    regex_syntax."${deps.regex."1.1.5".regex_syntax}".default = true;
+    thread_local."${deps.regex."1.1.5".thread_local}".default = true;
+    utf8_ranges."${deps.regex."1.1.5".utf8_ranges}".default = true;
+  }) [
+    (features_.aho_corasick."${deps."regex"."1.1.5"."aho_corasick"}" deps)
+    (features_.memchr."${deps."regex"."1.1.5"."memchr"}" deps)
+    (features_.regex_syntax."${deps."regex"."1.1.5"."regex_syntax"}" deps)
+    (features_.thread_local."${deps."regex"."1.1.5"."thread_local"}" deps)
+    (features_.utf8_ranges."${deps."regex"."1.1.5"."utf8_ranges"}" deps)
+  ];
+
+
 # end
 # regex-syntax-0.6.2
 
@@ -2655,6 +3029,27 @@ rec {
   ];
 
 
+# end
+# regex-syntax-0.6.6
+
+  crates.regex_syntax."0.6.6" = deps: { features?(features_."regex_syntax"."0.6.6" deps {}) }: buildRustCrate {
+    crateName = "regex-syntax";
+    version = "0.6.6";
+    description = "A regular expression parser.";
+    authors = [ "The Rust Project Developers" ];
+    sha256 = "1cjrdc3affa3rjfaxkp91xnf9k0fsqn9z4xqc280vv39nvrl8p8b";
+    dependencies = mapFeatures features ([
+      (crates."ucd_util"."${deps."regex_syntax"."0.6.6"."ucd_util"}" deps)
+    ]);
+  };
+  features_."regex_syntax"."0.6.6" = deps: f: updateFeatures f (rec {
+    regex_syntax."0.6.6".default = (f.regex_syntax."0.6.6".default or true);
+    ucd_util."${deps.regex_syntax."0.6.6".ucd_util}".default = true;
+  }) [
+    (features_.ucd_util."${deps."regex_syntax"."0.6.6"."ucd_util"}" deps)
+  ];
+
+
 # end
 # remove_dir_all-0.5.1
 
@@ -3029,6 +3424,76 @@ rec {
   }) [];
 
 
+# end
+# strsim-0.8.0
+
+  crates.strsim."0.8.0" = deps: { features?(features_."strsim"."0.8.0" deps {}) }: buildRustCrate {
+    crateName = "strsim";
+    version = "0.8.0";
+    description = "Implementations of string similarity metrics.\nIncludes Hamming, Levenshtein, OSA, Damerau-Levenshtein, Jaro, and Jaro-Winkler.\n";
+    authors = [ "Danny Guo <dannyguo91@gmail.com>" ];
+    sha256 = "0d3jsdz22wgjyxdakqnvdgmwjdvkximz50d9zfk4qlalw635qcvy";
+  };
+  features_."strsim"."0.8.0" = deps: f: updateFeatures f (rec {
+    strsim."0.8.0".default = (f.strsim."0.8.0".default or true);
+  }) [];
+
+
+# end
+# svg-0.5.12
+
+  crates.svg."0.5.12" = deps: { features?(features_."svg"."0.5.12" deps {}) }: buildRustCrate {
+    crateName = "svg";
+    version = "0.5.12";
+    description = "The package provides an SVG composer and parser.";
+    authors = [ "Felix Schütt <felix.schuett@maps4print.com>" "Ivan Ukhov <ivan.ukhov@gmail.com>" "Nicolas Silva <nical@fastmail.com>" "e-matteson <e.r.matteson@gmail.com>" ];
+    sha256 = "1w8bjw7lhp2h7f904yaifm5qxgvssa3311izmfck6z1wzx9fjkjp";
+  };
+  features_."svg"."0.5.12" = deps: f: updateFeatures f (rec {
+    svg."0.5.12".default = (f.svg."0.5.12".default or true);
+  }) [];
+
+
+# end
+# svg-tikz-0.2.0
+
+  crates.svg_tikz."0.2.0" = deps: { features?(features_."svg_tikz"."0.2.0" deps {}) }: buildRustCrate {
+    crateName = "svg-tikz";
+    version = "0.2.0";
+    description = "A customisable converter from SVG to TikZ. The library can be used to write custom converters, for instance to generate multiple different TikZ figures from a single SVG file, or to apply modifications to paths programmatically (this tool was originally designed with tilings in mind).";
+    authors = [ "Pierre-Étienne Meunier <pe@pijul.org>" ];
+    edition = "2018";
+    sha256 = "03c86xjxwhrp026ds3ff6wn83zivjcqyq1g7m53yzafyn6zwhzzf";
+    dependencies = mapFeatures features ([
+      (crates."clap"."${deps."svg_tikz"."0.2.0"."clap"}" deps)
+      (crates."env_logger"."${deps."svg_tikz"."0.2.0"."env_logger"}" deps)
+      (crates."failure"."${deps."svg_tikz"."0.2.0"."failure"}" deps)
+      (crates."hex"."${deps."svg_tikz"."0.2.0"."hex"}" deps)
+      (crates."log"."${deps."svg_tikz"."0.2.0"."log"}" deps)
+      (crates."regex"."${deps."svg_tikz"."0.2.0"."regex"}" deps)
+      (crates."svg"."${deps."svg_tikz"."0.2.0"."svg"}" deps)
+    ]);
+  };
+  features_."svg_tikz"."0.2.0" = deps: f: updateFeatures f (rec {
+    clap."${deps.svg_tikz."0.2.0".clap}".default = true;
+    env_logger."${deps.svg_tikz."0.2.0".env_logger}".default = true;
+    failure."${deps.svg_tikz."0.2.0".failure}".default = true;
+    hex."${deps.svg_tikz."0.2.0".hex}".default = true;
+    log."${deps.svg_tikz."0.2.0".log}".default = true;
+    regex."${deps.svg_tikz."0.2.0".regex}".default = true;
+    svg."${deps.svg_tikz."0.2.0".svg}".default = true;
+    svg_tikz."0.2.0".default = (f.svg_tikz."0.2.0".default or true);
+  }) [
+    (features_.clap."${deps."svg_tikz"."0.2.0"."clap"}" deps)
+    (features_.env_logger."${deps."svg_tikz"."0.2.0"."env_logger"}" deps)
+    (features_.failure."${deps."svg_tikz"."0.2.0"."failure"}" deps)
+    (features_.hex."${deps."svg_tikz"."0.2.0"."hex"}" deps)
+    (features_.log."${deps."svg_tikz"."0.2.0"."log"}" deps)
+    (features_.regex."${deps."svg_tikz"."0.2.0"."regex"}" deps)
+    (features_.svg."${deps."svg_tikz"."0.2.0"."svg"}" deps)
+  ];
+
+
 # end
 # syn-0.15.13
 
@@ -3160,6 +3625,72 @@ rec {
   ];
 
 
+# end
+# syn-0.15.30
+
+  crates.syn."0.15.30" = deps: { features?(features_."syn"."0.15.30" deps {}) }: buildRustCrate {
+    crateName = "syn";
+    version = "0.15.30";
+    description = "Parser for Rust source code";
+    authors = [ "David Tolnay <dtolnay@gmail.com>" ];
+    sha256 = "0rdjg37f7h1yqwmzqji4ll82xzzxv8k6vrf55p53c8dl49vqlgnx";
+    dependencies = mapFeatures features ([
+      (crates."proc_macro2"."${deps."syn"."0.15.30"."proc_macro2"}" deps)
+      (crates."unicode_xid"."${deps."syn"."0.15.30"."unicode_xid"}" deps)
+    ]
+      ++ (if features.syn."0.15.30".quote or false then [ (crates.quote."${deps."syn"."0.15.30".quote}" deps) ] else []));
+    features = mkFeatures (features."syn"."0.15.30" or {});
+  };
+  features_."syn"."0.15.30" = deps: f: updateFeatures f (rec {
+    proc_macro2 = fold recursiveUpdate {} [
+      { "${deps.syn."0.15.30".proc_macro2}"."proc-macro" =
+        (f.proc_macro2."${deps.syn."0.15.30".proc_macro2}"."proc-macro" or false) ||
+        (syn."0.15.30"."proc-macro" or false) ||
+        (f."syn"."0.15.30"."proc-macro" or false); }
+      { "${deps.syn."0.15.30".proc_macro2}".default = (f.proc_macro2."${deps.syn."0.15.30".proc_macro2}".default or false); }
+    ];
+    quote = fold recursiveUpdate {} [
+      { "${deps.syn."0.15.30".quote}"."proc-macro" =
+        (f.quote."${deps.syn."0.15.30".quote}"."proc-macro" or false) ||
+        (syn."0.15.30"."proc-macro" or false) ||
+        (f."syn"."0.15.30"."proc-macro" or false); }
+      { "${deps.syn."0.15.30".quote}".default = (f.quote."${deps.syn."0.15.30".quote}".default or false); }
+    ];
+    syn = fold recursiveUpdate {} [
+      { "0.15.30"."clone-impls" =
+        (f.syn."0.15.30"."clone-impls" or false) ||
+        (f.syn."0.15.30"."default" or false) ||
+        (syn."0.15.30"."default" or false); }
+      { "0.15.30"."derive" =
+        (f.syn."0.15.30"."derive" or false) ||
+        (f.syn."0.15.30"."default" or false) ||
+        (syn."0.15.30"."default" or false); }
+      { "0.15.30"."parsing" =
+        (f.syn."0.15.30"."parsing" or false) ||
+        (f.syn."0.15.30"."default" or false) ||
+        (syn."0.15.30"."default" or false); }
+      { "0.15.30"."printing" =
+        (f.syn."0.15.30"."printing" or false) ||
+        (f.syn."0.15.30"."default" or false) ||
+        (syn."0.15.30"."default" or false); }
+      { "0.15.30"."proc-macro" =
+        (f.syn."0.15.30"."proc-macro" or false) ||
+        (f.syn."0.15.30"."default" or false) ||
+        (syn."0.15.30"."default" or false); }
+      { "0.15.30"."quote" =
+        (f.syn."0.15.30"."quote" or false) ||
+        (f.syn."0.15.30"."printing" or false) ||
+        (syn."0.15.30"."printing" or false); }
+      { "0.15.30".default = (f.syn."0.15.30".default or true); }
+    ];
+    unicode_xid."${deps.syn."0.15.30".unicode_xid}".default = true;
+  }) [
+    (features_.proc_macro2."${deps."syn"."0.15.30"."proc_macro2"}" deps)
+    (features_.quote."${deps."syn"."0.15.30"."quote"}" deps)
+    (features_.unicode_xid."${deps."syn"."0.15.30"."unicode_xid"}" deps)
+  ];
+
+
 # end
 # synstructure-0.10.0
 
@@ -3320,6 +3851,27 @@ rec {
   ];
 
 
+# end
+# textwrap-0.11.0
+
+  crates.textwrap."0.11.0" = deps: { features?(features_."textwrap"."0.11.0" deps {}) }: buildRustCrate {
+    crateName = "textwrap";
+    version = "0.11.0";
+    description = "Textwrap is a small library for word wrapping, indenting, and\ndedenting strings.\n\nYou can use it to format strings (such as help and error messages) for\ndisplay in commandline applications. It is designed to be efficient\nand handle Unicode characters correctly.\n";
+    authors = [ "Martin Geisler <martin@geisler.net>" ];
+    sha256 = "0s25qh49n7kjayrdj4q3v0jk0jc6vy88rdw0bvgfxqlscpqpxi7d";
+    dependencies = mapFeatures features ([
+      (crates."unicode_width"."${deps."textwrap"."0.11.0"."unicode_width"}" deps)
+    ]);
+  };
+  features_."textwrap"."0.11.0" = deps: f: updateFeatures f (rec {
+    textwrap."0.11.0".default = (f.textwrap."0.11.0".default or true);
+    unicode_width."${deps.textwrap."0.11.0".unicode_width}".default = true;
+  }) [
+    (features_.unicode_width."${deps."textwrap"."0.11.0"."unicode_width"}" deps)
+  ];
+
+
 # end
 # thread_local-0.3.6
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c28fbb048b3c..eae6aa61ffab 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8237,6 +8237,8 @@ in
 
   svg2tikz = python27Packages.svg2tikz;
 
+  svg-tikz = (callPackage ../tools/typesetting/svg2tikz {}).svg_tikz {};
+
   pew = callPackage ../development/tools/pew {};
   pipenv = callPackage ../development/tools/pipenv {};
 
