From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] rustcBeta: Fix build
Date: Wed, 03 Aug 2016 08:26:33 +0000
Message-ID: <17316.c237175256@nixpkgs.nixlore.dev>
In-Reply-To: <17316@nixpkgs.nixlore.dev>
References: <17316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17316#issuecomment-237175256
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pulled a backtrace for that `segmentation fault 11` out of gdb. Maybe someone can make sense out of it:

```
#0  0x000000010076aac8 in CFRelease () from /nix/store/7akpgkhmbmdc9nj69wv0wr01pp9z92x6-CF-osx-10.9.5/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation
#1  0x000000010038e31b in stransport_connect ()
#2  0x00000001003979de in http_connect ()
#3  0x0000000100396f46 in http_action ()
#4  0x000000010039a184 in git_smart.connect ()
#5  0x0000000100383833 in git_remote_connect ()
#6  0x0000000100384002 in git_remote_fetch ()
#7  0x0000000100329504 in git2::remote::Remote::fetch::hf22a703e28682659 ()
#8  0x000000010021bda7 in cargo::sources::git::utils::fetch::_$u7b$$u7b$closure$u7d$$u7d$::h4505ef50fa16b942 ()
#9  0x0000000100214bab in cargo::sources::git::utils::fetch::h969cb9309bcaae70 ()
#10 0x0000000100237a2c in cargo::sources::registry::RegistrySource::do_update::hf310bfc89b20f31c ()
#11 0x000000010008ee5b in _$LT$sources..registry..RegistrySource$LT$$u27$cfg$GT$$u20$as$u20$core..source..Source$GT$::update::h2ca6fb87f187829e ()
#12 0x00000001000de130 in cargo::core::registry::PackageRegistry::ensure_loaded::h756a0c74cb30f33c ()
#13 0x00000001000e4d6b in _$LT$core..registry..PackageRegistry$LT$$u27$cfg$GT$$u20$as$u20$core..registry..Registry$GT$::query::h2b3b59a668f8397b ()
#14 0x00000001000cd272 in _$LT$$RF$$u27$a$u20$mut$u20$I$u20$as$u20$std..iter..Iterator$GT$::next::h2ee138e44a29d8c2 ()
#15 0x00000001000c6811 in cargo::core::resolver::Context::build_deps::h5d514997c1c12bc9 ()
#16 0x00000001000bedc4 in cargo::core::resolver::activate::h84824bf29ba071ae ()
#17 0x00000001000b8b02 in cargo::core::resolver::activate_deps_loop::he29eb0ad00974f9d ()
#18 0x00000001000b7004 in cargo::core::resolver::resolve::h8a35d33c5144340a ()
#19 0x00000001000f98fe in cargo::ops::resolve::resolve_with_previous::h4a25e46674f9dd8c ()
#20 0x00000001000f6cca in cargo::ops::resolve::resolve_pkg::h02c4f36849c2231c ()
#21 0x00000001000f50f9 in cargo::ops::cargo_compile::resolve_dependencies::hcb3c885ff9b99a6f ()
#22 0x00000001000f1c94 in cargo::ops::cargo_compile::compile_pkg::hb5fc06c82c8470e8 ()
#23 0x00000001000f0a8e in cargo::ops::cargo_compile::compile::h8a73cb42c0d5b921 ()
#24 0x00000001000176a6 in cargo::call_main_without_stdin::h47b6c412d41ff219 ()
#25 0x00000001000087e1 in cargo::execute::h8bbdddbb8cbc7a98 ()
#26 0x0000000100004ea4 in cargo::call_main_without_stdin::h25a1baa5cba46258 ()
#27 0x0000000100001db1 in cargo::main::h2b219a79f378c1ef ()
#28 0x0000000100422963 in std::sys_common::unwind::try::try_fn::h09ba69fd13531e58 ()
#29 0x000000010041a09c in __rust_try ()
#30 0x00000001004227a5 in std::rt::lang_start::h5b0863080165c75e ()
#31 0x00000001000018c4 in start ()
```
