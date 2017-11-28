From: "ben0x539" <ben0x539@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Tue, 28 Nov 2017 04:22:37 +0000
Message-ID: <31150.c347409491@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#issuecomment-347409491
X-GitHub-Login: ben0x539
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My next failure is in the `ring` crate:
```
Building build.rs (ring)
Running rustc --crate-name build_script_build build.rs --crate-type bin -C opt-level=3 --cfg feature="dev_urandom_fallback" --cfg feature="use_heap" --out-dir target/build/ring --emit=dep-info,link -L dependency=target/buildDeps --extern gcc=/nix/store/g5hbg72fsj5dcw247vymyf7pzcng5qbi-rust_gcc-0.3.54/lib/libgcc-daaba83e95.rlib --extern rayon=/nix/store/zgw2r8w97i0wknmv93n6g3all7j1dw0m-rust_rayon-0.8.2/lib/librayon-2646a6954c.rlib --cap-lints allow --color always
./pregenerated/p256-x86_64-asm-elf.S:4:1: error: unknown directive
.hidden GFp_ia32cap_P
^
./pregenerated/p256-x86_64-asm-elf.S:7:8: error: invalid alignment value
.align 64
       ^
./pregenerated/p256-x86_64-asm-elf.S:23:1: error: unknown directive
.hidden GFp_nistz256_add
^
./pregenerated/p256-x86_64-asm-elf.S:24:1: error: unknown directive
.type GFp_nistz256_add,@function
^
./pregenerated/p256-x86_64-asm-elf.S:25:8: error: invalid alignment value
.align 32
       ^
./pregenerated/aes-x86_64-elf.S:3:1: error: unknown directive
.type _x86_64_AES_encrypt,@function
^
./pregenerated/p256-x86_64-asm-elf.S:65:1: error: unknown directive
.size GFp_nistz256_add,.-GFp_nistz256_add
^
./pregenerated/p256-x86_64-asm-elf.S:70:1: error: unknown directive
.hidden GFp_nistz256_neg
^
./pregenerated/p256-x86_64-asm-elf.S:71:1: error: unknown directive
.type GFp_nistz256_neg,@function
^
./pregenerated/p256-x86_64-asm-elf.S:72:8: error: invalid alignment value
.align 32
       ^
./pregenerated/aes-x86_64-elf.S:155:1: error: unknown directive
.size _x86_64_AES_encrypt,.-_x86_64_./pregenerated/p256-x86_64-asm-elf.SAES:112:1: error: unknown directive
._encrsizey ptGFp_nis
^
tz256_neg,../pregenerated/aes-x86_64-elf.S:156:1-GFp_nist: error: unknown directive
.type _x86_64_AES_enczr256y_negp
t^_com
pact,@functi./pregenerated/p256-x86_64-asm-elf.S:on
^
120:1: error: unknown directive
.hidden GFp_nistz256_mul_mont
^
./pregenerated/p256-x86_64-asm-elf.S:121:1: error: unknown directive
.type GFp_nistz256_mul_mont,@function
^
./pregenerated/p256-x86_64-asm-elf.S:122:8: error: invalid alignment value
.align 32
       ^
./pregenerated/p256-x86_64-asm-elf.S:147:1: error: unknown directive
.size GFp_nistz256_mul_mont,.-GFp_nistz256_mul_mont
^
./pregenerated/p256-x86_64-asm-elf.S:149:1: error: unknown directive
.type __ecp_nistz256_mul_montq,@function
^
./pregenerated/p256-x86_64-asm-elf.S:150:8: error: invalid alignment value
.align 32
       ^
./pregenerated/aes-x86_64-elf.S:328:1: error: unknown directive
.size _x86_64_AES_encrypt_compact,.-_x86_64_AES_encrypt_compact
^
./pregenerated/aes-x86_64-elf.S:331:1: error: unknown directive
.hidden GFp_asm_AES_encrypt
^
./pregenerated/aes-x86_64-elf.S:332:1: error: unknown directive
.type GFp_asm_AES_encrypt,@function
^
./pregenerated/aes-x86_64-elf.S:333:1: error: unknown directive
.hidden GFp_asm_AES_encrypt
^
./pregenerated/p256-x86_64-asm-elf.S:363:1: error: unknown directive
.size __ecp_n./pregenerated/aes-x86_64-elf.S:istz256_mul394:_m1: error: ounknown directive
nt.q,.-__ecp_sinistz2z56e_mul_m GFp_aontq
^
sm_AES_encrypt./pregenerated/p256-x86_64-asm-elf.S:373:,.-GFp_a1s: error: unknown directive
m_.hiAdESden GF_encp_niryptstz2
5^
6_sqr_mont
./pregenerated/aes-x86_64-elf.S^:
397:1./pregenerated/p256-x86_64-asm-elf.S:: 374:error: 1: unknown directiveerror:
unknown directive.
h.idtdyen peG FGFpp_as_nmist_AzES2_s5et6_e_ncsryqpr_mt_keoyn
^t
,@function./pregenerated/aes-x86_64-elf.S
^
:398:1: error: unknown directive
.type GFp_./pregenerated/p256-x86_64-asm-elf.S:375:8: error: invalid alignment valueasm_AES_set
.ali_encrgn 32ypt_key,@f
unc       tion
^
^
./pregenerated/aes-x86_64-elf.S:416:1: error: unknown directive
.size GFp_asm_AES_set_enc./pregenerated/p256-x86_64-asm-elf.Sr:397:y1p: terror: unknown directive
.si_key,.-GFp_asm_AES_set_encrypzt_ke GFp_niey
^
st./pregenerated/aes-x86_64-elf.S:z418:1: 2error: 56_squnknown directiver
._tmypoent,.-G _xFp86__nis64_AEtSz2_set_encrypt_5k6_sqr_money,@tfun
c^t
ion
^
./pregenerated/p256-x86_64-asm-elf.S:399:1: error: unknown directive
.type __ecp_nistz256_sqr_montq,@function
^
./pregenerated/p256-x86_64-asm-elf.S:400:8: error: invalid alignment value
.align 32
       ^
./pregenerated/p256-x86_64-asm-elf.S:559:1: error: unknown directive
.size __ecp_nistz256_sqr_montq,.-__ecp_nistz256_sqr_montq
^
./pregenerated/p256-x86_64-asm-elf.S:563:1: error: unknown directive
.hidden GFp_nistz256_select_w5
^
./pregenerated/p256-x86_64-asm-elf.S:564:1: error: unknown directive
.type GFp_nistz256_select_w5,@function
^
./pregenerated/p256-x86_64-asm-elf.S:565:8: error: invalid alignment value
.align 32
       ^
./pregenerated/aes-x86_64-elf.S:593:1: error: unknown directive
.size _x86_64_AES_set_encrypt_key,.-_x86_64_AES_set_encrypt_key
^
./pregenerated/aes-x86_64-elf.S:594:8: error: invalid alignment value
.align 64
       ^
./pregenerated/p256-x86_64-asm-elf.S:618:1: error: unknown directive
.size GFp_nistz256_select_w5,.-GFp_nistz256_select_w5
^
./pregenerated/p256-x86_64-asm-elf.S:623:1: error: unknown directive
.hidden GFp_nistz256_select_w7
^
./pregenerated/p256-x86_64-asm-elf.S:624:1: error: unknown directive
.type GFp_nistz256_select_w7,@function
^
./pregenerated/p256-x86_64-asm-elf.S:625:8: error: invalid alignment value
.align 32
       ^
./pregenerated/p256-x86_64-asm-elf.S:667:1: error: unknown directive
.size GFp_nistz256_select_w7,.-GFp_nistz256_select_w7
^
./pregenerated/p256-x86_64-asm-elf.S:669:1: error: unknown directive
.hidden GFp_nistz256_avx2_select_w7
^
./pregenerated/p256-x86_64-asm-elf.S:670:1: error: unknown directive
.type GFp_nistz256_avx2_select_w7,@function
^
./pregenerated/p256-x86_64-asm-elf.S:671:8: error: invalid alignment value
.align 32
       ^
./pregenerated/p256-x86_64-asm-elf.S:675:1: error: unknown directive
.size GFp_nistz256_avx2_select_w7,.-GFp_nistz256_avx2_select_w7
^
./pregenerated/p256-x86_64-asm-elf.S:676:1: error: unknown directive
.type __ecp_nistz256_add_toq,@function
^
./pregenerated/p256-x86_64-asm-elf.S:677:8: error: invalid alignment value
.align 32
       ^
./pregenerated/p256-x86_64-asm-elf.S:706:1: error: unknown directive
.size __ecp_nistz256_add_toq,.-__ecp_nistz256_add_toq
^
./pregenerated/p256-x86_64-asm-elf.S:708:1: error: unknown directive
.type __ecp_nistz256_sub_fromq,@function
^
./pregenerated/p256-x86_64-asm-elf.S:709:8: error: invalid alignment value
.align 32
       ^
./pregenerated/p256-x86_64-asm-elf.S:737:1: error: unknown directive
.size __ecp_nistz256_sub_fromq,.-__ecp_nistz256_sub_fromq
^
./pregenerated/p256-x86_64-asm-elf.S:739:1: error: unknown directive
.type __ecp_nistz256_subq,@function
^
./pregenerated/p256-x86_64-asm-elf.S:740:8: error: invalid alignment value
.align 32
       ^
./pregenerated/p256-x86_64-asm-elf.S:764:1: error: unknown directive
.size __ecp_nistz256_subq,.-__ecp_nistz256_subq
^
./pregenerated/p256-x86_64-asm-elf.S:766:1: error: unknown directive
.type __ecp_nistz256_mul_by_2q,@function
^
./pregenerated/p256-x86_64-asm-elf.S:767:8: error: invalid alignment value
.align 32
       ^
./pregenerated/p256-x86_64-asm-elf.S:796:1: error: unknown directive
.size __ecp_nistz256_mul_by_2q,.-__ecp_nistz256_mul_by_2q
^
./pregenerated/p256-x86_64-asm-elf.S:798:1: error: unknown directive
.hidden GFp_nistz256_point_double
^
./pregenerated/p256-x86_64-asm-elf.S:799:./pregenerated/aes-x86_64-elf.S:985:8: error: invalid alignment value
.align 64
       ^
1: error: unknown directive
.type GFp_nistz256_point_double,@function
^
./pregenerated/p256-x86_64-asm-elf.S:800:8: error: invalid alignment value
.align 32
       ^
./pregenerated/p256-x86_64-asm-elf.S:999:1: error: unknown directive
.size GFp_nistz256_point_double,.-GFp_nistz256_point_double
^
./pregenerated/p256-x86_64-asm-elf.S:1001:1: error: unknown directive
.hidden GFp_nistz256_point_add
^
./pregenerated/p256-x86_64-asm-elf.S:1002:1: error: unknown directive
.type GFp_nistz256_point_add,@function
^
./pregenerated/p256-x86_64-asm-elf.S:1003:8: error: invalid alignment value
.align 32
       ^
./pregenerated/p256-x86_64-asm-elf.S:1176:8: error: invalid alignment value
.align 32
       ^
./pregenerated/p256-x86_64-asm-elf.S:1183:8: error: invalid alignment value
.align 32
       ^
./pregenerated/p256-x86_64-asm-elf.S:1396:1: error: unknown directive
.size GFp_nistz256_point_add,.-GFp_nistz256_point_add
^
./pregenerated/p256-x86_64-asm-elf.S:1398:1: error: unknown directive
.hidden GFp_nistz256_point_add_affine
^
./pregenerated/p256-x86_64-asm-elf.S:1399:1: error: unknown directive
.type GFp_nistz256_point_add_affine,@function
^
./pregenerated/p256-x86_64-asm-elf.S:1400:8: error: invalid alignment value
.align 32
       ^
./pregenerated/p256-x86_64-asm-elf.S:1699:1: error: unknown directive
.size GFp_nistz256_point_add_affine,.-GFp_nistz256_point_add_affine
^
thread '<unnamed>' panicked at 'execution failed', build.rs:636:8
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.
stack backtrace:
   0: std::sys::imp::backtrace::tracing::imp::unwind_backtrace
   1: std::panicking::default_hook::{{closure}}
   2: std::panicking::default_hook
   3: std::panicking::rust_panic_with_hook
   4: std::panicking::begin_panic_new
   5: build_script_build::run_command
   6: rayon::iter::internal::bridge_producer_consumer::helper
   7: std::panicking::try::do_call
   8: __rust_maybe_catch_panic
   9: rayon_core::join::join_context::{{closure}}
  10: rayon_core::registry::in_worker
  11: rayon::iter::internal::bridge_producer_consumer::helper
  12: std::panicking::try::do_call
  13: __rust_maybe_catch_panic
  14: rayon_core::join::join_context::{{closure}}
  15: rayon_core::registry::in_worker
  16: rayon::iter::internal::bridge_producer_consumer::helper
  17: std::panicking::try::do_call
  18: __rust_maybe_catch_panic
  19: rayon_core::join::join_context::{{closure}}
  20: rayon_core::registry::in_worker
  21: rayon::iter::internal::bridge_producer_consumer::helper
  22: std::panicking::try::do_call
  23: __rust_maybe_catch_panic
  24: rayon_core::join::join_context::{{closure}}
  25: rayon_core::registry::in_worker
  26: rayon::iter::internal::bridge_producer_consumer::helper
  27: std::panicking::try::do_call
  28: __rust_maybe_catch_panic
  29: rayon_core::join::join_context::{{closure}}
  30: rayon_core::registry::in_worker
  31: rayon::iter::internal::bridge_producer_consumer::helper
  32: rayon::iter::internal::bridge_producer_consumer::helper
  33: std::panicking::try::do_call
  34: __rust_maybe_catch_panic
  35: rayon_core::join::join_context::{{closure}}
  36: rayon_core::registry::in_worker
  37: rayon::iter::internal::bridge_producer_consumer::helper
  38: rayon_core::join::join_context::{{closure}}::{{closure}}
  39: std::panicking::try::do_call
  40: __rust_maybe_catch_panic
  41: <rayon_core::job::StackJob<L, F, R> as rayon_core::job::Job>::execute
  42: rayon_core::registry::WorkerThread::wait_until
thread '<unnamed>' panicked at 'execution failed', build.rs:636:8
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.
stack backtrace:
   0: std::sys::imp::backtrace::tracing::imp::unwind_backtrace
   1: std::panicking::default_hook::{{closure}}
   2: std::panicking::default_hook
   3: std::panicking::rust_panic_with_hook
   4: std::panicking::begin_panic_new
   5: build_script_build::run_command
   6: rayon::iter::internal::bridge_producer_consumer::helper
   7: std::panicking::try::do_call
   8: __rust_maybe_catch_panic
   9: rayon_core::join::join_context::{{closure}}
  10: rayon_core::registry::in_worker
  11: rayon::iter::internal::bridge_producer_consumer::helper
  12: std::panicking::try::do_call
  13: __rust_maybe_catch_panic
  14: rayon_core::join::join_context::{{closure}}
  15: rayon_core::registry::in_worker
  16: rayon::iter::internal::bridge_producer_consumer::helper
  17: std::panicking::try::do_call
  18: __rust_maybe_catch_panic
  19: rayon_core::join::join_context::{{closure}}
  20: rayon_core::registry::in_worker
  21: rayon::iter::internal::bridge_producer_consumer::helper
  22: std::panicking::try::do_call
  23: __rust_maybe_catch_panic
  24: <rayon_core::job::StackJob<L, F, R> as rayon_core::job::Job>::execute
  25: rayon_core::registry::WorkerThread::execute
  26: rayon_core::registry::WorkerThread::wait_until
  27: rayon_core::join::join_context::{{closure}}
  28: std::panicking::try::do_call
  29: __rust_maybe_catch_panic
  30: <rayon_core::job::StackJob<L, F, R> as rayon_core::job::Job>::execute
  31: rayon_core::registry::WorkerThread::wait_until
./pregenerated/aesni-x86_64-elf.S:4:1: error: unknown directive
.hidden GFp_ia32cap_P
^
./pregenerated/aesni-x86_64-elf.S:6:1: error: unknown directive
.hidden GFp_aesni_encrypt
^
./pregenerated/aesni-x86_64-elf.S:7:1: error: unknown directive
.type GFp_aesni_encrypt,@function
^
./pregenerated/aesni-x86_64-elf.S:28:1: error: unknown directive
.size GFp_aesni_encrypt,.-GFp_aesni_encrypt
^
./pregenerated/aesni-x86_64-elf.S:29:1: error: unknown directive
.type _aesni_encrypt2,@function
^
./pregenerated/aesni-x86_64-elf.S:57:1: error: unknown directive
.size _aesni_encrypt2,.-_aesni_encrypt2
^
./pregenerated/aesni-x86_64-elf.S:58:1: error: unknown directive
.type _aesni_encrypt3,@function
^
./pregenerated/aesni-x86_64-elf.S:91:1: error: unknown directive
.size _aesni_encrypt3,.-_aesni_encrypt3
^
./pregenerated/aesni-x86_64-elf.S:92:1: error: unknown directive
.type _aesni_encrypt4,@function
^
./pregenerated/aesni-x86_64-elf.S:131:1: error: unknown directive
.size _aesni_encrypt4,.-_aesni_encrypt4
^
./pregenerated/aesni-x86_64-elf.S:132:1: error: unknown directive
.type _aesni_encrypt6,@function
^
./pregenerated/aesni-x86_64-elf.S:185:1: error: unknown directive
.size _aesni_encrypt6,.-_aesni_encrypt6
^
./pregenerated/aesni-x86_64-elf.S:186:1: error: unknown directive
.type _aesni_encrypt8,@function
^
./pregenerated/aesni-gcm-x86_64-elf.S:4:1: error: unknown directive
.type _aesni_ctr32_ghash_6x,@function
^
./pregenerated/aesni-gcm-x86_64-elf.S:5:8: error: invalid alignment value
.align 32
       ^
./pregenerated/aesni-x86_64-elf.S:249:1: error: unknown directive
.size _aesni_encrypt8,.-_aesni_encrypt8
^
./pregenerated/aesni-x86_64-elf.S:251:1: error: unknown directive
.hidden GFp_aesni_ctr32_encrypt_blocks
^
./pregenerated/aesni-x86_64-elf.S:252:1: error: unknown directive
.type GFp_aesni_ctr32_encrypt_blocks,@function
^
./pregenerated/aesni-x86_64-elf.S:450:8: error: invalid alignment value
.align 32
       ^
./pregenerated/aesni-gcm-x86_64-elf.S:20:8: error: invalid alignment value
.align 32
       ^
./pregenerated/aesni-gcm-x86_64-elf.S:248:8: error: invalid alignment value
.align 32
       ^
./pregenerated/aesni-gcm-x86_64-elf.S:270:8: error: invalid alignment value
.align 32
       ^
./pregenerated/aesni-gcm-x86_64-elf.S:331:1: error: unknown directive
.size _aesni_ctr32_ghash_6x,.-_aesni_ctr32_ghash_6x
^
./pregenerated/aesni-gcm-x86_64-elf.S:333:1: error: unknown directive
.hidden GFp_aesni_gcm_decrypt
^
./pregenerated/aesni-gcm-x86_64-elf.S:334:1: error: unknown directive
.type GFp_aesni_gcm_decrypt,@function
^
./pregenerated/aesni-gcm-x86_64-elf.S:335:8: error: invalid alignment value
.align 32
       ^
./pregenerated/aesni-x86_64-elf.S:735:8: error: invalid alignment value
../pregenerated/aesni-gcm-x86_64-elf.S:429:1: error: unknown directive
.size GFp_aesni_gcm_decrypt,.-GFp_aesni_gcm_decrypt
^
./pregenerated/aesni-gcm-x86_64-elf.S:430:1: error: unknown directive
.type _aesni_ctr32_6x,@function
^
./pregenerated/aesni-gcm-x86_64-elf.S:431:8: error: invalid alignment value
.align 32
       ^
align 32
       ^
./pregenerated/aesni-gcm-x86_64-elf.S:497:8: error: invalid alignment value
.align 32
       ^
./pregenerated/aesni-x86_64-elf.S:764:8: error: invalid alignment value
.align 32
       ^
./pregenerated/aesni-gcm-x86_64-elf.S:519:1: error: unknown directive
.size _aesni_ctr32_6x,.-_aesni_ctr32_6x
^
./pregenerated/aesni-gcm-x86_64-elf.S:522:1: error: unknown directive
.hidden GFp_aesni_gcm_encrypt
^
./pregenerated/aesni-gcm-x86_64-elf.S:523:1: error: unknown directive
.type GFp_aesni_gcm_encrypt,@function
^
./pregenerated/aesni-gcm-x86_64-elf.S:524:8: error: invalid alignment value
.align 32
       ^
./pregenerated/aesni-x86_64-elf.S:822:1: error: unknown directive
.size GFp_aesni_ctr32_encrypt_blocks,.-GFp_aesni_ctr32_encrypt_blocks
^
./pregenerated/aesni-x86_64-elf.S:824:1: error: unknown directive
.hidden GFp_aesni_set_encrypt_key
^
./pregenerated/aesni-x86_64-elf.S:825:1: error: unknown directive
.type GFp_aesni_set_encrypt_key,@function
^
./pregenerated/aesni-gcm-x86_64-elf.S:784:1: error: unknown directive
.size GFp_aesni_gcm_encrypt,.-GFp_aesni_gcm_encrypt
^
./pregenerated/aesni-gcm-x86_64-elf.S:785:8: error: invalid alignment value
.align 64
       ^
./pregenerated/aesni-gcm-x86_64-elf.S:797:8: error: invalid alignment value
.align 64
       ^
./pregenerated/aesni-x86_64-elf.S:1193:1: error: unknown directive
.size GFp_aesni_set_encrypt_key,.-GFp_aesni_set_encrypt_key
^
./pregenerated/aesni-x86_64-elf.S:1194:1: error: unknown directive
.size __aesni_set_encrypt_key,.-__aesni_set_encrypt_key
^
./pregenerated/aesni-x86_64-elf.S:1195:8: error: invalid alignment value
.align 64
       ^
./pregenerated/aesni-x86_64-elf.S:1214:8: error: invalid alignment value
.align 64
       ^
thread '<unnamed>' panicked at 'execution failed', build.rs:636:8
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.
stack backtrace:
   0: std::sys::imp::backtrace::tracing::imp::unwind_backtrace
   1: std::panicking::default_hook::{{closure}}
   2: std::panicking::default_hook
   3: std::panicking::rust_panic_with_hook
   4: std::panicking::begin_panic_new
   5: build_script_build::run_command
   6: rayon::iter::internal::bridge_producer_consumer::helper
   7: std::panicking::try::do_call
   8: __rust_maybe_catch_panic
   9: <rayon_core::job::StackJob<L, F, R> as rayon_core::job::Job>::execute
  10: rayon_core::join::join_recover_from_panic
  11: rayon_core::join::join_context::{{closure}}
  12: rayon_core::registry::in_worker
  13: rayon::iter::internal::bridge_producer_consumer::helper
  14: std::panicking::try::do_call
  15: __rust_maybe_catch_panic
  16: rayon_core::join::join_context::{{closure}}
  17: rayon_core::registry::in_worker
  18: rayon::iter::internal::bridge_producer_consumer::helper
  19: std::panicking::try::do_call
  20: __rust_maybe_catch_panic
  21: rayon_core::join::join_context::{{closure}}
  22: rayon_core::registry::in_worker
  23: rayon::iter::internal::bridge_producer_consumer::helper
  24: std::panicking::try::do_call
  25: __rust_maybe_catch_panic
  26: <rayon_core::job::StackJob<L, F, R> as rayon_core::job::Job>::execute
  27: rayon_core::registry::WorkerThread::execute
  28: rayon_core::registry::WorkerThread::wait_until
  29: rayon_core::join::join_context::{{closure}}
  30: std::panicking::try::do_call
  31: __rust_maybe_catch_panic
  32: <rayon_core::job::StackJob<L, F, R> as rayon_core::job::Job>::execute
  33: rayon_core::registry::WorkerThread::wait_until
thread '<unnamed>' panicked at 'execution failed', build.rs:636:8
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.
stack backtrace:
   0: std::sys::imp::backtrace::tracing::imp::unwind_backtrace
   1: std::panicking::default_hook::{{closure}}
   2: std::panicking::default_hook
   3: std::panicking::rust_panic_with_hook
   4: std::panicking::begin_panic_new
   5: build_script_build::run_command
   6: rayon::iter::internal::bridge_producer_consumer::helper
   7: std::panicking::try::do_call
   8: __rust_maybe_catch_panic
   9: <rayon_core::job::StackJob<L, F, R> as rayon_core::job::Job>::execute
  10: rayon_core::join::join_recover_from_panic
  11: rayon_core::join::join_context::{{closure}}
  12: rayon_core::registry::in_worker
  13: rayon::iter::internal::bridge_producer_consumer::helper
  14: std::panicking::try::do_call
  15: __rust_maybe_catch_panic
  16: rayon_core::join::join_context::{{closure}}
  17: rayon_core::registry::in_worker
  18: rayon::iter::internal::bridge_producer_consumer::helper
  19: std::panicking::try::do_call
  20: __rust_maybe_catch_panic
  21: rayon_core::join::join_context::{{closure}}
  22: rayon_core::registry::in_worker
  23: rayon::iter::internal::bridge_producer_consumer::helper
  24: std::panicking::try::do_call
  25: __rust_maybe_catch_panic
  26: rayon_core::join::join_context::{{closure}}
  27: rayon_core::registry::in_worker
  28: rayon::iter::internal::bridge_producer_consumer::helper
  29: std::panicking::try::do_call
  30: __rust_maybe_catch_panic
  31: rayon_core::join::join_context::{{closure}}
  32: rayon_core::registry::in_worker
  33: rayon::iter::internal::bridge_producer_consumer::helper
  34: rayon::iter::internal::bridge_producer_consumer::helper
  35: std::panicking::try::do_call
  36: __rust_maybe_catch_panic
  37: rayon_core::join::join_context::{{closure}}
  38: rayon_core::registry::in_worker
  39: rayon::iter::internal::bridge_producer_consumer::helper
  40: rayon_core::join::join_context::{{closure}}::{{closure}}
  41: std::panicking::try::do_call
  42: __rust_maybe_catch_panic
  43: <rayon_core::job::StackJob<L, F, R> as rayon_core::job::Job>::execute
  44: rayon_core::registry::WorkerThread::wait_until
./pregenerated/ghash-x86_64-elf.S:4:1: error: unknown directive
.hidden GFp_ia32cap_P
^
./pregenerated/ghash-x86_64-elf.S:7:1: error: unknown directive
.hidden GFp_gcm_gmult_4bit
^
./pregenerated/ghash-x86_64-elf.S:8:1: error: unknown directive
.type GFp_gcm_gmult_4bit,@function
^
./pregenerated/ghash-x86_64-elf.S:99:1: error: unknown directive
.size GFp_gcm_gmult_4bit,.-GFp_gcm_gmult_4bit
^
./pregenerated/ghash-x86_64-elf.S:101:1: error: unknown directive
.hidden GFp_gcm_ghash_4bit
^
./pregenerated/ghash-x86_64-elf.S:102:1: error: unknown directive
.type GFp_gcm_ghash_4bit,@function
^
./pregenerated/bsaes-x86_64-elf.S:5:1: error: unknown directive
.hidden GFp_asm_AES_encrypt
^
./pregenerated/bsaes-x86_64-elf.S:7:1: error: unknown directive
.type _bsaes_encrypt8,@function
^
./pregenerated/bsaes-x86_64-elf.S:8:8: error: invalid alignment value
.align 64
       ^
./pregenerated/bsaes-x86_64-elf.S:477:1: error: unknown directive
.size _bsaes_encrypt8,.-_bsaes_./pregenerated/ghash-x86_64-elf.S:666:1: error: unknown directive
.size GFp_gcm_ghash_4bit,.-GFp_gcm_ghash_4bit
^
./pregenerated/ghash-x86_64-elf.S:668:1: error: unknown directive
.hidden GFp_gcm_init_clmul
^
./pregenerated/ghash-x86_64-elf.S:669:1: error: unknown directive
.type GFp_gcm_init_clmul,@function
^
encrypt8
^
./pregenerated/bsaes-x86_64-elf.S:478:1: error: unknown directive
.type _bsaes_key_convert,@function
^
./pregenerated/bsaes-x86_64-elf.S:559:1: error: unknown directive
.size _bsaes_key_convert,.-_b./pregenerated/ghash-x86_64-elf.S:823:saes_k1: error: unknown directiveey_convert
^
./pregenerated/bsaes-x86_64-elf.S:561:1: error: unknown directive
.hidden GFp_bsae
.size GFs_ctr3p_gcm_2_einit_clmul,nc.-GFp_gcm_ryptinit_c_lmul
^
b./pregenerated/ghash-x86_64-elf.S:825locks
^
:./pregenerated/bsaes-x86_64-elf.S:562:1: error: unknown directive
.type GFp_b1: error: unknown directives
.hiddenaes_ctr32 GFp_gcm_g_encmult_ryptclmul
_^
b./pregenerated/ghash-x86_64-elf.S:826:1: error: unknown directive
lock.tys,@fpe GunctioFn
^
p_gcm_gmult_clmul,@function
^
./pregenerated/ghash-x86_64-elf.S:875:1: error: unknown directive
.siz./pregenerated/bsaes-x86_64-elf.S:758:1: error: unknown directive
.size GFp_bsaes_ctr32_encrypt_blocks,.-GFp_bsaes_ctr32_encrypt_blocks
^
./pregenerated/bsaes-x86_64-elf.S:760:1: error: unknown directive
.type _bsaes_const,@object
^
./pregenerated/bsaes-x86_64-elf.S:761:8: error: invalid alignment value
.align 64
       ^
./pregenerated/bsaes-x86_64-elf.S:811:8: error: invalid alignment value
.align 64
       ^
./pregenerated/bsaes-x86_64-elf.S:812:1: error: unknown directive
.size _bsaes_const,.-_bsaes_const
^
e GFp_gcm_gmult_clmul,.-GFp_gcm_gmult_clmul
^
./pregenerated/ghash-x86_64-elf.S:877:1: error: unknown directive
.hidden GFp_gcm_ghash_clmul
^
./pregenerated/ghash-x86_64-elf.S:878:1: error: unknown directive
.type GFp_gcm_ghash_clmul,@function
^
./pregenerated/ghash-x86_64-elf.S:879:8: error: invalid alignment value
.align 32
       ^
./pregenerated/ghash-x86_64-elf.S:953:8: error: invalid alignment value
.align 32
       ^
./pregenerated/ghash-x86_64-elf.S:1107:8: error: invalid alignment value
.align 32
       ^
./pregenerated/ghash-x86_64-elf.S:1259:1: error: unknown directive
.size GFp_gcm_ghash_clmul,.-GFp_gcm_ghash_clmul
^
./pregenerated/ghash-x86_64-elf.S:1261:1: error: unknown directive
.hidden GFthread '<unnamed>' panicked at 'execution failed', build.rs:636:8
p_gcm_init_avx
^
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.
stack backtrace:
   0: std::sys::imp::backtrace::tracing::imp::unwind_backtrace
   1: std::panicking::default_hook::{{closure}}
   2: std::panicking::default_hook
   3: std::panicking::rust_panic_with_hook
   4: std::panicking::begin_panic_new
   5: build_script_build::run_command
   6: rayon::iter::internal::bridge_producer_consumer::helper
   7: std::panicking::try::do_call
   8: __rust_maybe_catch_panic
   9: rayon_core::join::join_context::{{closure}}
  10: rayon_core::registry::in_worker
  11: rayon::iter::internal::bridge_producer_consumer::helper
  12: std::panicking::try::do_call
  13: __rust_maybe_catch_panic
  14: <rayon_core::job::StackJob<L, F, R> as rayon_core::job::Job>::execute
  15: rayon_core::join::join_recover_from_panic
  16: rayon_core::join::join_context::{{closure}}
  17: rayon_core::registry::in_worker
  18: rayon::iter::internal::bridge_producer_consumer::helper
  19: std::panicking::try::do_call
  20: __rust_maybe_catch_panic
  21: rayon_core::join::join_context::{{closure}}
  22: rayon_core::registry::in_worker
  23: rayon::iter::internal::bridge_producer_consumer::helper
  24: std::panicking::try::do_call
  25: __rust_maybe_catch_panic
  26: rayon_core::join::join_context::{{closure}}
  27: rayon_core::registry::in_worker
  28: rayon::iter::internal::bridge_producer_consumer::helper
  29: std::panicking::try::do_call
  30: __rust_maybe_catch_panic
  31: rayon_core::join::join_context::{{closure}}
  32: rayon_core::registry::in_worker
  33: rayon::iter::internal::bridge_producer_consumer./pregenerated/ghash-x86_64-elf.S:1262:1: error: ::unknown directivehelper
  34: rayon::iter::internal::bridge_producer_consumer::helper
  35: std::panicking::try::do_call
  36: __rust_maybe_catch_panic
  37: rayon_core::join::join_context::{{closure}}
  38: rayon_core::registry::in_worker
  39: rayon::iter::internal::bridge_producer_consumer::helper
  40: rayon_core::join::join_context::{{closure}}::{{closure}}
  41: std::panicking::try::do_call
  42: __rust_maybe_catch_panic
  43: <rayon_core::job::StackJob<L,
F, R> as rayon_core::job::Job>::execute
  44: rayon_core::registry::WorkerThread::wait_until
.type GFp_gcm_init_avx,@function
^
./pregenerated/ghash-x86_64-elf.S:1263:8: error: invalid alignment value
.align 32
       ^
./pregenerated/ghash-x86_64-elf.S:1288:8: error: invalid alignment value
.align 32
       ^
./pregenerated/ghash-x86_64-elf.S:1367:1: error: unknown directive
.size GFp_gcm_init_avx,.-GFp_gcm_init_avx
^
./pregenerated/ghash-x86_64-elf.S:1369:1: error: unknown directive
.hidden GFp_gcm_gmult_avx
^
./pregenerated/ghash-x86_64-elf.S:1370:1: error: unknown directive
.type GFp_gcm_gmult_avx,@function
^
./pregenerated/ghash-x86_64-elf.S:1371:8: error: invalid alignment value
.align 32
       ^
./pregenerated/ghash-x86_64-elf.S:1374:1: error: unknown directive
.size GFp_gcm_gmult_avx,.-GFp_gcm_gmult_avx
^
./pregenerated/ghash-x86_64-elf.S:1376:1: error: unknown directive
.hidden GFp_gcm_ghash_avx
^
./pregenerated/ghash-x86_64-elf.S:1377:1: error: unknown directive
.type GFp_gcm_ghash_avx,@function
^
./pregenerated/ghash-x86_64-elf.S:1378:8: error: invalid alignment value
.align 32
       ^
./pregenerated/ghash-x86_64-elf.S:1485:8: error: invalid alignment value
.align 32
       ^
./pregenerated/ghash-x86_64-elf.S:1605:8: error: invalid alignment value
.align 32
       ^
./pregenerated/ghash-x86_64-elf.S:1709:8: error: invalid alignment value
.align 32
       ^
./pregenerated/ghash-x86_64-elf.S:1751:1: error: unknown directive
.size GFp_gcm_ghash_avx,.-GFp_gcm_ghash_avx
^
./pregenerated/ghash-x86_64-elf.S:1752:8: error: invalid alignment value
.align 64
       ^
./pregenerated/ghash-x86_64-elf.S:1761:8: error: invalid alignment value
.align 64
       ^
./pregenerated/ghash-x86_64-elf.S:1762:1: error: unknown directive
.type .Lrem_4bit,@object
^
./pregenerated/ghash-x86_64-elf.S:1768:1: error: unknown directive
.type .Lrem_8bit,@object
^
./pregenerated/ghash-x86_64-elf.S:1804:8: error: invalid alignment value
.align 64
       ^
thread '<unnamed>' panicked at 'execution failed', build.rs:636:8
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.
stack backtrace:
   0: std::sys::imp::backtrace::tracing::imp::unwind_backtrace
   1: std::panicking::default_hook::{{closure}}
   2: std::panicking::default_hook
   3: std::panicking::rust_panic_with_hook
   4: std::panicking::begin_panic_new
   5: build_script_build::run_command
   6: rayon::iter::internal::bridge_producer_consumer::helper
   7: std::panicking::try::do_call
   8: __rust_maybe_catch_panic
   9: rayon_core::join::join_context::{{closure}}
  10: rayon_core::registry::in_worker
  11: rayon::iter::internal::bridge_producer_consumer::helper
  12: std::panicking::try::do_call
  13: __rust_maybe_catch_panic
  14: <rayon_core::job::StackJob<L, F, R> as rayon_core::job::Job>::execute
  15: rayon_core::join::join_recover_from_panic
  16: rayon_core::join::join_context::{{closure}}
  17: rayon_core::registry::in_worker
  18: rayon::iter::internal::bridge_producer_consumer::helper
  19: std::panicking::try::do_call
  20: __rust_maybe_catch_panic
  21: rayon_core::join::join_context::{{closure}}
  22: rayon_core::registry::in_worker
  23: rayon::iter::internal::bridge_producer_consumer::helper
  24: std::panicking::try::do_call
  25: __rust_maybe_catch_panic
  26: <rayon_core::job::StackJob<L, F, R> as rayon_core::job::Job>::execute
  27: rayon_core::registry::WorkerThread::execute
  28: rayon_core::registry::WorkerThread::wait_until
  29: rayon_core::join::join_context::{{closure}}
  30: std::panicking::try::do_call
  31: __rust_maybe_catch_panic
  32: <rayon_core::job::StackJob<L, F, R> as rayon_core::job::Job>::execute
  33: rayon_core::registry::WorkerThread::wait_until
./pregenerated/vpaes-x86_64-elf.S:19:1: error: unknown directive
.type _vpaes_encrypt_core,@function
^
./pregenerated/vpaes-x86_64-elf.S:102:1: error: unknown directive
.size _vpaes_encrypt_core,.-_vpaes_encrypt_core
^
./pregenerated/vpaes-x86_64-elf.S:109:1: error: unknown directive
.type _vpaes_schedule_core,@function
^
./pregenerated/vpaes-x86_64-elf.S:264:1: error: unknown directive
.size _vpaes_schedule_core,.-_vpaes_schedule_core
^
./pregenerated/vpaes-x86_64-elf.S:280:1: error: unknown directive
.type _vpaes_schedule_192_smear,@function
^
./pregenerated/vpaes-x86_64-elf.S:291:1: error: unknown directive
.size _vpaes_schedule_192_smear,.-_vpaes_schedule_192_smear
^
./pregenerated/vpaes-x86_64-elf.S:311:1: error: unknown directive
.type _vpaes_schedule_round,@function
^
./pregenerated/vpaes-x86_64-elf.S:367:1: error: unknown directive
.size _vpaes_schedule_round,.-_vpaes_schedule_round
^
./pregenerated/vpaes-x86_64-elf.S:378:1: error: unknown directive
.type _vpaes_schedule_transform,@function
^
./pregenerated/vpaes-x86_64-elf.S:391:1: error: unknown directive
.size _vpaes_schedule_transform,.-_vpaes_schedule_transform
^
./pregenerated/vpaes-x86_64-elf.S:416:1: error: unknown directive
.type _vpaes_schedule_mangle,@function
^
./pregenerated/vpaes-x86_64-elf.S:439:1: error: unknown directive
.size _vpaes_schedule_mangle,.-_vpaes_schedule_mangle
^
./pregenerated/vpaes-x86_64-elf.S:445:1: error: unknown directive
.hidden GFp_vpaes_set_encrypt_key
^
./pregenerated/vpaes-x86_64-elf.S:446:1: error: unknown directive
.type GFp_vpaes_set_encrypt_key,@function
^
./pregenerated/vpaes-x86_64-elf.S:459:1: error: unknown directive
.size GFp_vpaes_set_encrypt_key,.-GFp_vpaes_set_encrypt_key
^
./pregenerated/vpaes-x86_64-elf.S:462:1: error: unknown directive
.hidden GFp_vpaes_encrypt
^
./pregenerated/vpaes-x86_64-elf.S:463:1: error: unknown directive
.type GFp_vpaes_encrypt,@function
^
./pregenerated/vpaes-x86_64-elf.S:471:1: error: unknown directive
.size GFp_vpaes_encrypt,.-GFp_vpaes_encrypt
^
./pregenerated/vpaes-x86_64-elf.S:478:1: error: unknown directive
.type _vpaes_preheat,@function
^
./pregenerated/vpaes-x86_64-elf.S:490:1: error: unknown directive
.size _vpaes_preheat,.-_vpaes_preheat
^
./pregenerated/vpaes-x86_64-elf.S:496:1: error: unknown directive
.type _vpaes_consts,@object
^
./pregenerated/vpaes-x86_64-elf.S:497:8: error: invalid alignment value
.align 64
       ^
thread '<unnamed>' panicked at 'execution failed', build.rs:636:8
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.
stack backtrace:
   0: std::sys::imp::backtrace::tracing::imp::unwind_backtrace
   1: std::panicking::default_hook::{{closure}}
   2: std::panicking::default_hook
   3: std::panicking::rust_panic_with_hook
   4: std::panicking::begin_panic_new
   5: build_script_build::run_command
   6: rayon::iter::internal::bridge_producer_consumer::helper
   7: std::panicking::try::do_call
   8: __rust_maybe_catch_panic
   9: <rayon_core::job::StackJob<L, F, R> as rayon_core::job::Job>::execute
  10: rayon_core::join::join_recover_from_panic
  11: rayon_core::join::join_context::{{closure}}
  12: rayon_core::registry::in_worker
  13: rayon::iter::internal::bridge_producer_consumer::helper
  14: std::panicking::try::do_call
  15: __rust_maybe_catch_panic
  16: <rayon_core::job::StackJob<L, F, R> as rayon_core::job::Job>::execute
  17: rayon_core::join::join_recover_from_panic
  18: rayon_core::join::join_context::{{closure}}
  19: rayon_core::registry::in_worker
  20: rayon::iter::internal::bridge_producer_consumer::helper
  21: std::panicking::try::do_call
  22: __rust_maybe_catch_panic
  23: rayon_core::join::join_context::{{closure}}
  24: rayon_core::registry::in_worker
  25: rayon::iter::internal::bridge_producer_consumer::helper
  26: std::panicking::try::do_call
  27: __rust_maybe_catch_panic
  28: rayon_core::join::join_context::{{closure}}
  29: rayon_core::registry::in_worker
  30: rayon::iter::internal::bridge_producer_consumer::helper
  31: std::panicking::try::do_call
  32: __rust_maybe_catch_panic
  33: rayon_core::join::join_context::{{closure}}
  34: rayon_core::registry::in_worker
  35: rayon::iter::internal::bridge_producer_consumer::helper
  36: rayon::iter::internal::bridge_producer_consumer::helper
  37: std::panicking::try::do_call
  38: __rust_maybe_catch_panic
  39: rayon_core::join::join_context::{{closure}}
  40: rayon_core::registry::in_worker
  41: rayon::iter::internal::bridge_producer_consumer::helper
  42: rayon_core::join::join_context::{{closure}}::{{closure}}
  43: std::panicking::try::do_call
  44: __rust_maybe_catch_panic
  45: <rayon_core::job::StackJob<L, F, R> as rayon_core::job::Job>::execute
  46: rayon_core::registry::WorkerThread::wait_until
./pregenerated/poly1305-x86_64-elf.S:5:1: error: unknown directive
.hidden GFp_ia32cap_P
^
./pregenerated/poly1305-x86_64-elf.S:8:1: error: unknown directive
.hidden GFp_poly1305_init_asm
^
./pregenerated/poly1305-x86_64-elf.S:9:1: error: unknown directive
.hidden GFp_poly1305_init_asm
^
./pregenerated/poly1305-x86_64-elf.S:11:1: error: unknown directive
.hidden GFp_poly1305_blocks
^
./pregenerated/poly1305-x86_64-elf.S:12:1: error: unknown directive
.hidden GFp_poly1305_blocks
^
./pregenerated/poly1305-x86_64-elf.S:14:1: error: unknown directive
.hidden GFp_poly1305_emit
^
./pregenerated/poly1305-x86_64-elf.S:15:1: error: unknown directive
.hidden GFp_poly1305_emit
^
./pregenerated/poly1305-x86_64-elf.S:17:1: error: unknown directive
.type GFp_poly1305_init_asm,@function
^
./pregenerated/poly1305-x86_64-elf.S:18:8: error: invalid alignment value
.align 32
       ^
./pregenerated/poly1305-x86_64-elf.S:50:1: error: unknown directive
.size GFp_poly1305_init_asm,.-GFp_poly1305_init_asm
^
./pregenerated/poly1305-x86_64-elf.S:52:1: error: unknown directive
.type GFp_poly1305_blocks,@function
^
./pregenerated/poly1305-x86_64-elf.S:53:8: error: invalid alignment value
.align 32
       ^
./pregenerated/poly1305-x86_64-elf.S:82:8: error: invalid alignment value
.align 32
       ^
./pregenerated/poly1305-x86_64-elf.S:144:1: error: unknown directive
.size GFp_poly1305_blocks,.-GFp_poly1305_blocks
^
./pregenerated/poly1305-x86_64-elf.S:146:1: error: unknown directive
.type GFp_poly1305_emit,@function
^
./pregenerated/poly1305-x86_64-elf.S:147:8: error: invalid alignment value
.align 32
       ^
./pregenerated/poly1305-x86_64-elf.S:169:1: error: unknown directive
.size GFp_poly1305_emit,.-GFp_poly1305_emit
^
./pregenerated/poly1305-x86_64-elf.S:170:1: error: unknown directive
.type __poly1305_block,@function
^
./pregenerated/poly1305-x86_64-elf.S:171:8: error: invalid alignment value
.align 32
       ^
./pregenerated/poly1305-x86_64-elf.S:212:1: error: unknown directive
.size __poly1305_block,.-__poly1305_block
^
./pregenerated/poly1305-x86_64-elf.S:214:1: error: unknown directive
.type __poly1305_init_avx,@function
^
./pregenerated/poly1305-x86_64-elf.S:215:8: error: invalid alignment value
.align 32
       ^
./pregenerated/poly1305-x86_64-elf.S:374:1: error: unknown directive
.size __poly1305_init_avx,.-__poly1305_init_avx
^
./pregenerated/poly1305-x86_64-elf.S:376:1: error: unknown directive
.type poly1305_blocks_avx,@function
^
./pregenerated/poly1305-x86_64-elf.S:377:8: error: invalid alignment value
.align 32
       ^
./pregenerated/poly1305-x86_64-elf.S:488:8: error: invalid alignment value
.align 32
       ^
./pregenerated/poly1305-x86_64-elf.S:515:8: error: invalid alignment value
.align 32
       ^
./pregenerated/poly1305-x86_64-elf.S:592:8: error: invalid alignment value
.align 32
       ^
./pregenerated/poly1305-x86_64-elf.S:684:8: error: invalid alignment value
.align 32
       ^
./pregenerated/poly1305-x86_64-elf.S:1163:1: error: unknown directive
.size poly1305_blocks_avx,.-poly1305_blocks_avx
^
./pregenerated/poly1305-x86_64-elf.S:1165:1: error: unknown directive
.type poly1305_emit_avx,@function
^
./pregenerated/poly1305-x86_64-elf.S:1166:8: error: invalid alignment value
.align 32
       ^
./pregenerated/poly1305-x86_64-elf.S:1218:1: error: unknown directive
.size poly1305_emit_avx,.-poly1305_emit_avx
^
./pregenerated/poly1305-x86_64-elf.S:1219:1: error: unknown directive
.type poly1305_blocks_avx2,@function
^
./pregenerated/poly1305-x86_64-elf.S:1220:8: error: invalid alignment value
.align 32
       ^
./pregenerated/poly1305-x86_64-elf.S:1337:8: error: invalid alignment value
.align 32
       ^
./pregenerated/poly1305-x86_64-elf.S:1364:8: error: invalid alignment value
.align 32
       ^
./pregenerated/poly1305-x86_64-elf.S:1446:8: error: invalid alignment value
.align 32
       ^
./pregenerated/poly1305-x86_64-elf.S:1530:8: error: invalid alignment value
.align 32
       ^
./pregenerated/poly1305-x86_64-elf.S:1821:1: error: unknown directive
.size poly1305_blocks_avx2,.-poly1305_blocks_avx2
^
./pregenerated/poly1305-x86_64-elf.S:1822:8: error: invalid alignment value
.align 64
       ^
thread '<unnamed>' panicked at 'execution failed', build.rs:636:8
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.
stack backtrace:
   0: std::sys::imp::backtrace::tracing::imp::unwind_backtrace
   1: std::panicking::default_hook::{{closure}}
   2: std::panicking::default_hook
   3: std::panicking::rust_panic_with_hook
   4: std::panicking::begin_panic_new
   5: build_script_build::run_command
   6: rayon::iter::internal::bridge_producer_consumer::helper
   7: std::panicking::try::do_call
   8: __rust_maybe_catch_panic
   9: <rayon_core::job::StackJob<L, F, R> as rayon_core::job::Job>::execute
  10: rayon_core::join::join_recover_from_panic
  11: rayon_core::join::join_context::{{closure}}
  12: rayon_core::registry::in_worker
  13: rayon::iter::internal::bridge_producer_consumer::helper
  14: std::panicking::try::do_call
  15: __rust_maybe_catch_panic
  16: <rayon_core::job::StackJob<L, F, R> as rayon_core::job::Job>::execute
  17: rayon_core::join::join_recover_from_panic
  18: rayon_core::join::join_context::{{closure}}
  19: rayon_core::registry::in_worker
  20: rayon::iter::internal::bridge_producer_consumer::helper
  21: std::panicking::try::do_call
  22: __rust_maybe_catch_panic
  23: rayon_core::join::join_context::{{closure}}
  24: rayon_core::registry::in_worker
  25: rayon::iter::internal::bridge_producer_consumer::helper
  26: std::panicking::try::do_call
  27: __rust_maybe_catch_panic
  28: <rayon_core::job::StackJob<L, F, R> as rayon_core::job::Job>::execute
  29: rayon_core::registry::WorkerThread::execute
  30: rayon_core::registry::WorkerThread::wait_until
  31: rayon_core::join::join_context::{{closure}}
  32: std::panicking::try::do_call
  33: __rust_maybe_catch_panic
  34: <rayon_core::job::StackJob<L, F, R> as rayon_core::job::Job>::execute
  35: rayon_core::registry::WorkerThread::wait_until
./pregenerated/x86_64-mont-elf.S:5:1: error: unknown directive
.hidden GFp_ia32cap_P
^
./pregenerated/x86_64-mont-elf.S:8:1: error: unknown directive
.hidden GFp_bn_mul_mont
^
./pregenerated/x86_64-mont-elf.S:9:1: error: unknown directive
.type GFp_bn_mul_mont,@function
^
./pregenerated/x86_64-mont-elf.S:259:1: error: unknown directive
.size GFp_bn_mul_mont,.-GFp_bn_mul_mont
^
./pregenerated/x86_64-mont-elf.S:260:1: error: unknown directive
.type bn_mul4x_mont,@function
^
./pregenerated/x86_64-mont-elf.S:691:1: error: unknown directive
.size bn_mul4x_mont,.-bn_mul4x_mont
^
./pregenerated/x86_64-mont-elf.S:693:1: error: unknown directive
.hidden GFp_bn_sqr8x_internal
^
./pregenerated/x86_64-mont-elf.S:695:1: error: unknown directive
.type bn_sqr8x_mont,@function
^
./pregenerated/x86_64-mont-elf.S:696:8: error: invalid alignment value
.align 32
       ^
./pregenerated/x86_64-mont-elf.S:737:8: error: invalid alignment value
.align 32
       ^
./pregenerated/x86_64-mont-elf.S:788:8: error: invalid alignment value
.align 32
       ^
./pregenerated/x86_64-mont-elf.S:819:8: error: invalid alignment value
.align 32
       ^
./pregenerated/x86_64-mont-elf.S:862:1: error: unknown directive
.size bn_sqr8x_mont,.-bn_sqr8x_mont
^
thread '<unnamed>' panicked at 'execution failed', build.rs:636:8
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.
stack backtrace:
   0: std::sys::imp::backtrace::tracing::imp::unwind_backtrace
   1: std::panicking::default_hook::{{closure}}
   2: std::panicking::default_hook
   3: std::panicking::rust_panic_with_hook
   4: std::panicking::begin_panic_new
   5: build_script_build::run_command
   6: rayon::iter::internal::bridge_producer_consumer::helper
   7: std::panicking::try::do_call
   8: __rust_maybe_catch_panic
   9: rayon_core::join::join_context::{{closure}}
  10: rayon_core::registry::in_worker
  11: rayon::iter::internal::bridge_producer_consumer::helper
  12: std::panicking::try::do_call
  13: __rust_maybe_catch_panic
  14: rayon_core::join::join_context::{{closure}}
  15: rayon_core::registry::in_worker
  16: rayon::iter::internal::bridge_producer_consumer::helper
  17: std::panicking::try::do_call
  18: __rust_maybe_catch_panic
  19: <rayon_core::job::StackJob<L, F, R> as rayon_core::job::Job>::execute
  20: rayon_core::join::join_recover_from_panic
  21: rayon_core::join::join_context::{{closure}}
  22: rayon_core::registry::in_worker
  23: rayon::iter::internal::bridge_producer_consumer::helper
  24: std::panicking::try::do_call
  25: __rust_maybe_catch_panic
  26: rayon_core::join::join_context::{{closure}}
  27: rayon_core::registry::in_worker
  28: rayon::iter::internal::bridge_producer_consumer::helper
  29: std::panicking::try::do_call
  30: __rust_maybe_catch_panic
  31: rayon_core::join::join_context::{{closure}}
  32: rayon_core::registry::in_worker
  33: rayon::iter::internal::bridge_producer_consumer::helper
  34: rayon::iter::internal::bridge_producer_consumer::helper
  35: std::panicking::try::do_call
  36: __rust_maybe_catch_panic
  37: rayon_core::join::join_context::{{closure}}
  38: rayon_core::registry::in_worker
  39: rayon::iter::internal::bridge_producer_consumer::helper
  40: rayon_core::join::join_context::{{closure}}::{{closure}}
  41: std::panicking::try::do_call
  42: __rust_maybe_catch_panic
  43: <rayon_core::job::StackJob<L, F, R> as rayon_core::job::Job>::execute
  44: rayon_core::registry::WorkerThread::wait_until
./pregenerated/sha512-x86_64-elf.S:5:1: error: unknown directive
.hidden GFp_ia32cap_P
^
./pregenerated/sha512-x86_64-elf.S:7:1: error: unknown directive
.hidden GFp_sha512_block_data_order
^
./pregenerated/sha512-x86_64-elf.S:8:1: error: unknown directive
.type GFp_sha512_block_data_order,@function
^
./pregenerated/sha512-x86_64-elf.S:1711:1: error: unknown directive
.size GFp_sha512_block_data_order,.-GFp_sha512_block_data_order
^
./pregenerated/sha512-x86_64-elf.S:1712:8: error: invalid alignment value
.align 64
       ^
./pregenerated/sha512-x86_64-elf.S:1713:1: error: unknown directive
.type K512,@object
^
./pregenerated/sha512-x86_64-elf.S:1799:1: error: unknown directive
.type GFp_sha512_block_data_order_avx,@function
^
./pregenerated/sha512-x86_64-elf.S:1800:8: error: invalid alignment value
.align 64
       ^
./pregenerated/sha512-x86_64-elf.S:2945:1: error: unknown directive
.size GFp_sha512_block_data_order_avx,.-GFp_sha512_block_data_order_avx
^
./pregenerated/sha512-x86_64-elf.S:2946:1: error: unknown directive
.type GFp_sha512_block_data_order_avx2,@function
^
./pregenerated/sha512-x86_64-elf.S:2947:8: error: invalid alignment value
.align 64
       ^
./pregenerated/sha512-x86_64-elf.S:4283:1: error: unknown directive
.size GFp_sha512_block_data_order_avx2,.-GFp_sha512_block_data_order_avx2
^
thread '<unnamed>' panicked at 'execution failed', build.rs:636:8
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.
stack backtrace:
   0: std::sys::imp::backtrace::tracing::imp::unwind_backtrace
   1: std::panicking::default_hook::{{closure}}
   2: std::panicking::default_hook
   3: std::panicking::rust_panic_with_hook
   4: std::panicking::begin_panic_new
   5: build_script_build::run_command
   6: rayon::iter::internal::bridge_producer_consumer::helper
   7: std::panicking::try::do_call
   8: __rust_maybe_catch_panic
   9: rayon_core::join::join_context::{{closure}}
  10: rayon_core::registry::in_worker
  11: rayon::iter::internal::bridge_producer_consumer::helper
  12: std::panicking::try::do_call
  13: __rust_maybe_catch_panic
  14: rayon_core::join::join_context::{{closure}}
  15: rayon_core::registry::in_worker
  16: rayon::iter::internal::bridge_producer_consumer::helper
  17: std::panicking::try::do_call
  18: __rust_maybe_catch_panic
  19: <rayon_core::job::StackJob<L, F, R> as rayon_core::job::Job>::execute
  20: rayon_core::join::join_recover_from_panic
  21: rayon_core::join::join_context::{{closure}}
  22: rayon_core::registry::in_worker
  23: rayon::iter::internal::bridge_producer_consumer::helper
  24: std::panicking::try::do_call
  25: __rust_maybe_catch_panic
  26: <rayon_core::job::StackJob<L, F, R> as rayon_core::job::Job>::execute
  27: rayon_core::registry::WorkerThread::execute
  28: rayon_core::registry::WorkerThread::wait_until
  29: rayon_core::join::join_context::{{closure}}
  30: std::panicking::try::do_call
  31: __rust_maybe_catch_panic
  32: <rayon_core::job::StackJob<L, F, R> as rayon_core::job::Job>::execute
  33: rayon_core::registry::WorkerThread::wait_until
./pregenerated/x86_64-mont5-elf.S:5:1: error: unknown directive
.hidden GFp_ia32cap_P
^
./pregenerated/x86_64-mont5-elf.S:8:1: error: unknown directive
.hidden GFp_bn_mul_mont_gather5
^
./pregenerated/x86_64-mont5-elf.S:9:1: error: unknown directive
.type GFp_bn_mul_mont_gather5,@function
^
./pregenerated/x86_64-mont5-elf.S:10:8: error: invalid alignment value
.align 64
       ^
./pregenerated/x86_64-mont5-elf.S:444:1: error: unknown directive
.size GFp_bn_mul_mont_gather5,.-GFp_bn_mul_mont_gather5
^
./pregenerated/x86_64-mont5-elf.S:445:1: error: unknown directive
.type bn_mul4x_mont_gather5,@function
^
./pregenerated/x86_64-mont5-elf.S:446:8: error: invalid alignment value
.align 32
       ^
./pregenerated/x86_64-mont5-elf.S:491:8: error: invalid alignment value
.align 32
       ^
./pregenerated/x86_64-mont5-elf.S:546:1: error: unknown directive
.size bn_mul4x_mont_gather5,.-bn_mul4x_mont_gather5
^
./pregenerated/x86_64-mont5-elf.S:548:1: error: unknown directive
.type mul4x_internal,@function
^
./pregenerated/x86_64-mont5-elf.S:549:8: error: invalid alignment value
.align 32
       ^
./pregenerated/x86_64-mont5-elf.S:728:8: error: invalid alignment value
.align 32
       ^
./pregenerated/x86_64-mont5-elf.S:835:8: error: invalid alignment value
.align 32
       ^
./pregenerated/x86_64-mont5-elf.S:932:8: error: invalid alignment value
.align 32
       ^
./pregenerated/x86_64-mont5-elf.S:1072:1: error: unknown directive
.size mul4x_internal,.-mul4x_internal
^
./pregenerated/x86_64-mont5-elf.S:1074:1: error: unknown directive
.hidden GFp_bn_power5
^
./pregenerated/x86_64-mont5-elf.S:1075:1: error: unknown directive
.type GFp_bn_power5,@function
^
./pregenerated/x86_64-mont5-elf.S:1076:8: error: invalid alignment value
.align 32
       ^
./pregenerated/x86_64-mont5-elf.S:1117:8: error: invalid alignment value
.align 32
       ^
./pregenerated/x86_64-mont5-elf.S:1203:1: error: unknown directive
.size GFp_bn_power5,.-GFp_bn_power5
^
./pregenerated/x86_64-mont5-elf.S:1206:1: error: unknown directive
.hidden GFp_bn_sqr8x_internal
^
./pregenerated/x86_64-mont5-elf.S:1207:1: error: unknown directive
.hidden GFp_bn_sqr8x_internal
^
./pregenerated/x86_64-mont5-elf.S:1208:1: error: unknown directive
.type GFp_bn_sqr8x_internal,@function
^
./pregenerated/x86_64-mont5-elf.S:1209:8: error: invalid alignment value
.align 32
       ^
./pregenerated/x86_64-mont5-elf.S:1329:8: error: invalid alignment value
.align 32
       ^
./pregenerated/x86_64-mont5-elf.S:1413:8: error: invalid alignment value
.align 32
       ^
./pregenerated/x86_64-mont5-elf.S:1462:8: error: invalid alignment value
.align 32
       ^
./pregenerated/x86_64-mont5-elf.S:1624:8: error: invalid alignment value
.align 32
       ^
./pregenerated/x86_64-mont5-elf.S:1737:8: error: invalid alignment value
.align 32
       ^
./pregenerated/x86_64-mont5-elf.S:1759:8: error: invalid alignment value
.align 32
       ^
./pregenerated/x86_64-mont5-elf.S:1852:8: error: invalid alignment value
.align 32
       ^
./pregenerated/x86_64-mont5-elf.S:1943:8: error: invalid alignment value
.align 32
       ^
./pregenerated/x86_64-mont5-elf.S:1986:1: error: unknown directive
.size GFp_bn_sqr8x_internal,.-GFp_bn_sqr8x_internal
^
./pregenerated/x86_64-mont5-elf.S:1987:1: error: unknown directive
.type __bn_post4x_internal,@function
^
./pregenerated/x86_64-mont5-elf.S:1988:8: error: invalid alignment value
.align 32
       ^
./pregenerated/x86_64-mont5-elf.S:2040:1: error: unknown directive
.size __bn_post4x_internal,.-__bn_post4x_internal
^
./pregenerated/x86_64-mont5-elf.S:2042:1: error: unknown directive
.hidden GFp_bn_from_montgomery
^
./pregenerated/x86_64-mont5-elf.S:2043:1: error: unknown directive
.type GFp_bn_from_montgomery,@function
^
./pregenerated/x86_64-mont5-elf.S:2044:8: error: invalid alignment value
.align 32
       ^
./pregenerated/x86_64-mont5-elf.S:2050:1: error: unknown directive
.size GFp_bn_from_montgomery,.-GFp_bn_from_montgomery
^
./pregenerated/x86_64-mont5-elf.S:2052:1: error: unknown directive
.type bn_from_mont8x,@function
^
./pregenerated/x86_64-mont5-elf.S:2053:8: error: invalid alignment value
.align 32
       ^
./pregenerated/x86_64-mont5-elf.S:2095:8: error: invalid alignment value
.align 32
       ^
./pregenerated/x86_64-mont5-elf.S:2142:8: error: invalid alignment value
.align 32
       ^
./pregenerated/x86_64-mont5-elf.S:2173:8: error: invalid alignment value
.align 32
       ^
./pregenerated/x86_64-mont5-elf.S:2203:1: error: unknown directive
.size bn_from_mont8x,.-bn_from_mont8x
^
./pregenerated/x86_64-mont5-elf.S:2205:1: error: unknown directive
.hidden GFp_bn_scatter5
^
./pregenerated/x86_64-mont5-elf.S:2206:1: error: unknown directive
.type GFp_bn_scatter5,@function
^
./pregenerated/x86_64-mont5-elf.S:2221:1: error: unknown directive
.size GFp_bn_scatter5,.-GFp_bn_scatter5
^
./pregenerated/x86_64-mont5-elf.S:2224:1: error: unknown directive
.hidden GFp_bn_gather5
^
./pregenerated/x86_64-mont5-elf.S:2225:1: error: unknown directive
.type GFp_bn_gather5,@function
^
./pregenerated/x86_64-mont5-elf.S:2226:8: error: invalid alignment value
.align 32
       ^
./pregenerated/x86_64-mont5-elf.S:2322:8: error: invalid alignment value
.align 32
       ^
./pregenerated/x86_64-mont5-elf.S:2386:1: error: unknown directive
.size GFp_bn_gather5,.-GFp_bn_gather5
^
./pregenerated/x86_64-mont5-elf.S:2387:8: error: invalid alignment value
.align 64
       ^
thread '<unnamed>' panicked at 'execution failed', build.rs:636:8
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.
stack backtrace:
   0: std::sys::imp::backtrace::tracing::imp::unwind_backtrace
   1: std::panicking::default_hook::{{closure}}
   2: std::panicking::default_hook
   3: std::panicking::rust_panic_with_hook
   4: std::panicking::begin_panic_new
   5: build_script_build::run_command
   6: rayon::iter::internal::bridge_producer_consumer::helper
   7: std::panicking::try::do_call
   8: __rust_maybe_catch_panic
   9: <rayon_core::job::StackJob<L, F, R> as rayon_core::job::Job>::execute
  10: rayon_core::join::join_recover_from_panic
  11: rayon_core::join::join_context::{{closure}}
  12: rayon_core::registry::in_worker
  13: rayon::iter::internal::bridge_producer_consumer::helper
  14: std::panicking::try::do_call
  15: __rust_maybe_catch_panic
  16: rayon_core::join::join_context::{{closure}}
  17: rayon_core::registry::in_worker
  18: rayon::iter::internal::bridge_producer_consumer::helper
  19: std::panicking::try::do_call
  20: __rust_maybe_catch_panic
  21: <rayon_core::job::StackJob<L, F, R> as rayon_core::job::Job>::execute
  22: rayon_core::join::join_recover_from_panic
  23: rayon_core::join::join_context::{{closure}}
  24: rayon_core::registry::in_worker
  25: rayon::iter::internal::bridge_producer_consumer::helper
  26: std::panicking::try::do_call
  27: __rust_maybe_catch_panic
  28: rayon_core::join::join_context::{{closure}}
  29: rayon_core::registry::in_worker
  30: rayon::iter::internal::bridge_producer_consumer::helper
  31: std::panicking::try::do_call
  32: __rust_maybe_catch_panic
  33: rayon_core::join::join_context::{{closure}}
  34: rayon_core::registry::in_worker
  35: rayon::iter::internal::bridge_producer_consumer::helper
  36: rayon::iter::internal::bridge_producer_consumer::helper
  37: std::panicking::try::do_call
  38: __rust_maybe_catch_panic
  39: rayon_core::join::join_context::{{closure}}
  40: rayon_core::registry::in_worker
  41: rayon::iter::internal::bridge_producer_consumer::helper
  42: rayon_core::join::join_context::{{closure}}::{{closure}}
  43: std::panicking::try::do_call
  44: __rust_maybe_catch_panic
  45: <rayon_core::job::StackJob<L, F, R> as rayon_core::job::Job>::execute
  46: rayon_core::registry::WorkerThread::wait_until
./pregenerated/sha256-x86_64-elf.S:5:1: error: unknown directive
.hidden GFp_ia32cap_P
^
./pregenerated/sha256-x86_64-elf.S:7:1: error: unknown directive
.hidden GFp_sha256_block_data_order
^
./pregenerated/sha256-x86_64-elf.S:8:1: error: unknown directive
.type GFp_sha256_block_data_order,@function
^
./pregenerated/sha256-x86_64-elf.S:1715:1: error: unknown directive
.size GFp_sha256_block_data_order,.-GFp_sha256_block_data_order
^
./pregenerated/sha256-x86_64-elf.S:1716:8: error: invalid alignment value
.align 64
       ^
./pregenerated/sha256-x86_64-elf.S:1717:1: error: unknown directive
.type K256,@object
^
./pregenerated/sha256-x86_64-elf.S:1759:1: error: unknown directive
.type GFp_sha256_block_data_order_shaext,@function
^
./pregenerated/sha256-x86_64-elf.S:1760:8: error: invalid alignment value
.align 64
       ^
./pregenerated/sha256-x86_64-elf.S:1965:1: error: unknown directive
.size GFp_sha256_block_data_order_shaext,.-GFp_sha256_block_data_order_shaext
^
./pregenerated/sha256-x86_64-elf.S:1966:1: error: unknown directive
.type GFp_sha256_block_data_order_ssse3,@function
^
./pregenerated/sha256-x86_64-elf.S:1967:8: error: invalid alignment value
.align 64
       ^
./pregenerated/sha256-x86_64-elf.S:3060:1: error: unknown directive
.size GFp_sha256_block_data_order_ssse3,.-GFp_sha256_block_data_order_ssse3
^
./pregenerated/sha256-x86_64-elf.S:3061:1: error: unknown directive
.type GFp_sha256_block_data_order_avx,@function
^
./pregenerated/sha256-x86_64-elf.S:3062:8: error: invalid alignment value
.align 64
       ^
./pregenerated/sha256-x86_64-elf.S:4117:1: error: unknown directive
.size GFp_sha256_block_data_order_avx,.-GFp_sha256_block_data_order_avx
^
./pregenerated/sha256-x86_64-elf.S:4118:1: error: unknown directive
.type GFp_sha256_block_data_order_avx2,@function
^
./pregenerated/sha256-x86_64-elf.S:4119:8: error: invalid alignment value
.align 64
       ^
./pregenerated/sha256-x86_64-elf.S:5361:1: error: unknown directive
.size GFp_sha256_block_data_order_avx2,.-GFp_sha256_block_data_order_avx2
^
thread '<unnamed>' panicked at 'execution failed', build.rs:636:8
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.
stack backtrace:
   0: std::sys::imp::backtrace::tracing::imp::unwind_backtrace
   1: std::panicking::default_hook::{{closure}}
   2: std::panicking::default_hook
   3: std::panicking::rust_panic_with_hook
   4: std::panicking::begin_panic_new
   5: build_script_build::run_command
   6: rayon::iter::internal::bridge_producer_consumer::helper
   7: std::panicking::try::do_call
   8: __rust_maybe_catch_panic
   9: <rayon_core::job::StackJob<L, F, R> as rayon_core::job::Job>::execute
  10: rayon_core::join::join_recover_from_panic
  11: rayon_core::join::join_context::{{closure}}
  12: rayon_core::registry::in_worker
  13: rayon::iter::internal::bridge_producer_consumer::helper
  14: std::panicking::try::do_call
  15: __rust_maybe_catch_panic
  16: rayon_core::join::join_context::{{closure}}
  17: rayon_core::registry::in_worker
  18: rayon::iter::internal::bridge_producer_consumer::helper
  19: std::panicking::try::do_call
  20: __rust_maybe_catch_panic
  21: <rayon_core::job::StackJob<L, F, R> as rayon_core::job::Job>::execute
  22: rayon_core::join::join_recover_from_panic
  23: rayon_core::join::join_context::{{closure}}
  24: rayon_core::registry::in_worker
  25: rayon::iter::internal::bridge_producer_consumer::helper
  26: std::panicking::try::do_call
  27: __rust_maybe_catch_panic
  28: <rayon_core::job::StackJob<L, F, R> as rayon_core::job::Job>::execute
  29: rayon_core::registry::WorkerThread::execute
  30: rayon_core::registry::WorkerThread::wait_until
  31: rayon_core::join::join_context::{{closure}}
  32: std::panicking::try::do_call
  33: __rust_maybe_catch_panic
  34: <rayon_core::job::StackJob<L, F, R> as rayon_core::job::Job>::execute
  35: rayon_core::registry::WorkerThread::wait_until
./pregenerated/chacha-x86_64-elf.S:5:1: error: unknown directive
.hidden GFp_ia32cap_P
^
./pregenerated/chacha-x86_64-elf.S:7:8: error: invalid alignment value
.align 64
       ^
./pregenerated/chacha-x86_64-elf.S:26:8: error: invalid alignment value
.align 64
       ^
./pregenerated/chacha-x86_64-elf.S:37:1: error: unknown directive
.hidden GFp_ChaCha20_ctr32
^
./pregenerated/chacha-x86_64-elf.S:38:1: error: unknown directive
.type GFp_ChaCha20_ctr32,@function
^
./pregenerated/chacha-x86_64-elf.S:39:8: error: invalid alignment value
.align 64
       ^
./pregenerated/chacha-x86_64-elf.S:69:8: error: invalid alignment value
.align 32
       ^
./pregenerated/chacha-x86_64-elf.S:93:8: error: invalid alignment value
.align 32
       ^
./pregenerated/chacha-x86_64-elf.S:302:1: error: unknown directive
.size GFp_ChaCha20_ctr32,.-GFp_ChaCha20_ctr32
^
./pregenerated/chacha-x86_64-elf.S:303:1: error: unknown directive
.type ChaCha20_ssse3,@function
^
./pregenerated/chacha-x86_64-elf.S:304:8: error: invalid alignment value
.align 32
       ^
./pregenerated/chacha-x86_64-elf.S:327:8: error: invalid alignment value
.align 32
       ^
./pregenerated/chacha-x86_64-elf.S:338:8: error: invalid alignment value
.align 32
       ^
./pregenerated/chacha-x86_64-elf.S:435:1: error: unknown directive
.size ChaCha20_ssse3,.-ChaCha20_ssse3
^
./pregenerated/chacha-x86_64-elf.S:436:1: error: unknown directive
.type ChaCha20_4x,@function
^
./pregenerated/chacha-x86_64-elf.S:437:8: error: invalid alignment value
.align 32
       ^
./pregenerated/chacha-x86_64-elf.S:500:8: error: invalid alignment value
.align 32
       ^
./pregenerated/chacha-x86_64-elf.S:528:8: error: invalid alignment value
.align 32
       ^
./pregenerated/chacha-x86_64-elf.S:849:8: error: invalid alignment value
.align 32
       ^
./pregenerated/chacha-x86_64-elf.S:876:8: error: invalid alignment value
.align 32
       ^
./pregenerated/chacha-x86_64-elf.S:916:8: error: invalid alignment value
.align 32
       ^
./pregenerated/chacha-x86_64-elf.S:983:1: error: unknown directive
.size ChaCha20_4x,.-ChaCha20_4x
^
./pregenerated/chacha-x86_64-elf.S:984:1: error: unknown directive
.type ChaCha20_8x,@function
^
./pregenerated/chacha-x86_64-elf.S:985:8: error: invalid alignment value
.align 32
       ^
./pregenerated/chacha-x86_64-elf.S:1049:8: error: invalid alignment value
.align 32
       ^
./pregenerated/chacha-x86_64-elf.S:1077:8: error: invalid alignment value
.align 32
       ^
./pregenerated/chacha-x86_64-elf.S:1376:8: error: invalid alignment value
.align 32
       ^
./pregenerated/chacha-x86_64-elf.S:1392:8: error: invalid alignment value
.align 32
       ^
./pregenerated/chacha-x86_64-elf.S:1412:8: error: invalid alignment value
.align 32
       ^
./pregenerated/chacha-x86_64-elf.S:1436:8: error: invalid alignment value
.align 32
       ^
./pregenerated/chacha-x86_64-elf.S:1464:8: error: invalid alignment value
.align 32
       ^
./pregenerated/chacha-x86_64-elf.S:1496:8: error: invalid alignment value
.align 32
       ^
./pregenerated/chacha-x86_64-elf.S:1532:8: error: invalid alignment value
.align 32
       ^
./pregenerated/chacha-x86_64-elf.S:1585:1: error: unknown directive
.size ChaCha20_8x,.-ChaCha20_8x
^
thread '<unnamed>' panicked at 'execution failed', build.rs:636:8
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.
stack backtrace:
   0: std::sys::imp::backtrace::tracing::imp::unwind_backtrace
   1: std::panicking::default_hook::{{closure}}
   2: std::panicking::default_hook
   3: std::panicking::rust_panic_with_hook
   4: std::panicking::begin_panic_new
   5: build_script_build::run_command
   6: rayon::iter::internal::bridge_producer_consumer::helper
   7: std::panicking::try::do_call
   8: __rust_maybe_catch_panic
   9: rayon_core::join::join_context::{{closure}}
  10: rayon_core::registry::in_worker
  11: rayon::iter::internal::bridge_producer_consumer::helper
  12: std::panicking::try::do_call
  13: __rust_maybe_catch_panic
  14: <rayon_core::job::StackJob<L, F, R> as rayon_core::job::Job>::execute
  15: rayon_core::join::join_recover_from_panic
  16: rayon_core::join::join_context::{{closure}}
  17: rayon_core::registry::in_worker
  18: rayon::iter::internal::bridge_producer_consumer::helper
  19: std::panicking::try::do_call
  20: __rust_maybe_catch_panic
  21: <rayon_core::job::StackJob<L, F, R> as rayon_core::job::Job>::execute
  22: rayon_core::join::join_recover_from_panic
  23: rayon_core::join::join_context::{{closure}}
  24: rayon_core::registry::in_worker
  25: rayon::iter::internal::bridge_producer_consumer::helper
  26: std::panicking::try::do_call
  27: __rust_maybe_catch_panic
  28: rayon_core::join::join_context::{{closure}}
  29: rayon_core::registry::in_worker
  30: rayon::iter::internal::bridge_producer_consumer::helper
  31: std::panicking::try::do_call
  32: __rust_maybe_catch_panic
  33: rayon_core::join::join_context::{{closure}}
  34: rayon_core::registry::in_worker
  35: rayon::iter::internal::bridge_producer_consumer::helper
  36: rayon::iter::internal::bridge_producer_consumer::helper
  37: std::panicking::try::do_call
  38: __rust_maybe_catch_panic
  39: rayon_core::join::join_context::{{closure}}
  40: rayon_core::registry::in_worker
  41: rayon::iter::internal::bridge_producer_consumer::helper
  42: rayon_core::join::join_context::{{closure}}::{{closure}}
  43: std::panicking::try::do_call
  44: __rust_maybe_catch_panic
  45: <rayon_core::job::StackJob<L, F, R> as rayon_core::job::Job>::execute
  46: rayon_core::registry::WorkerThread::wait_until
./pregenerated/ecp_nistz256-x86_64-elf.S:4:1: error: unknown directive
.hidden GFp_ia32cap_P
^
./pregenerated/ecp_nistz256-x86_64-elf.S:7:8: error: invalid alignment value
.align 64
       ^
./pregenerated/ecp_nistz256-x86_64-elf.S:19:1: error: unknown directive
.hidden GFp_p256_scalar_mul_mont
^
./pregenerated/ecp_nistz256-x86_64-elf.S:20:1: error: unknown directive
.type GFp_p256_scalar_mul_mont,@function
^
./pregenerated/ecp_nistz256-x86_64-elf.S:21:8: error: invalid alignment value
.align 32
       ^
./pregenerated/ecp_nistz256-x86_64-elf.S:300:1: error: unknown directive
.size GFp_p256_scalar_mul_mont,.-GFp_p256_scalar_mul_mont
^
./pregenerated/ecp_nistz256-x86_64-elf.S:307:1: error: unknown directive
.hidden GFp_p256_scalar_sqr_rep_mont
^
./pregenerated/ecp_nistz256-x86_64-elf.S:308:1: error: unknown directive
.type GFp_p256_scalar_sqr_rep_mont,@function
^
./pregenerated/ecp_nistz256-x86_64-elf.S:309:8: error: invalid alignment value
.align 32
       ^
./pregenerated/ecp_nistz256-x86_64-elf.S:576:1: error: unknown directive
.size GFp_p256_scalar_sqr_rep_mont,.-GFp_p256_scalar_sqr_rep_mont
^
thread '<unnamed>' panicked at 'execution failed', build.rs:636:8
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.
stack backtrace:
   0: std::sys::imp::backtrace::tracing::imp::unwind_backtrace
   1: std::panicking::default_hook::{{closure}}
   2: std::panicking::default_hook
   3: std::panicking::rust_panic_with_hook
   4: std::panicking::begin_panic_new
   5: build_script_build::run_command
   6: rayon::iter::internal::bridge_producer_consumer::helper
   7: std::panicking::try::do_call
   8: __rust_maybe_catch_panic
   9: <rayon_core::job::StackJob<L, F, R> as rayon_core::job::Job>::execute
  10: rayon_core::join::join_recover_from_panic
  11: rayon_core::join::join_context::{{closure}}
  12: rayon_core::registry::in_worker
  13: rayon::iter::internal::bridge_producer_consumer::helper
  14: std::panicking::try::do_call
  15: __rust_maybe_catch_panic
  16: <rayon_core::job::StackJob<L, F, R> as rayon_core::job::Job>::execute
  17: rayon_core::join::join_recover_from_panic
  18: rayon_core::join::join_context::{{closure}}
  19: rayon_core::registry::in_worker
  20: rayon::iter::internal::bridge_producer_consumer::helper
  21: std::panicking::try::do_call
  22: __rust_maybe_catch_panic
  23: <rayon_core::job::StackJob<L, F, R> as rayon_core::job::Job>::execute
  24: rayon_core::join::join_recover_from_panic
  25: rayon_core::join::join_context::{{closure}}
  26: rayon_core::registry::in_worker
  27: rayon::iter::internal::bridge_producer_consumer::helper
  28: std::panicking::try::do_call
  29: __rust_maybe_catch_panic
  30: rayon_core::join::join_context::{{closure}}
  31: rayon_core::registry::in_worker
  32: rayon::iter::internal::bridge_producer_consumer::helper
  33: std::panicking::try::do_call
  34: __rust_maybe_catch_panic
  35: rayon_core::join::join_context::{{closure}}
  36: rayon_core::registry::in_worker
  37: rayon::iter::internal::bridge_producer_consumer::helper
  38: rayon::iter::internal::bridge_producer_consumer::helper
  39: std::panicking::try::do_call
  40: __rust_maybe_catch_panic
  41: rayon_core::join::join_context::{{closure}}
  42: rayon_core::registry::in_worker
  43: rayon::iter::internal::bridge_producer_consumer::helper
  44: rayon_core::join::join_context::{{closure}}::{{closure}}
  45: std::panicking::try::do_call
  46: __rust_maybe_catch_panic
  47: <rayon_core::job::StackJob<L, F, R> as rayon_core::job::Job>::execute
  48: rayon_core::registry::WorkerThread::wait_until
builder for ‘/nix/store/66ps9jrq21wm20bqzcvxm4m0kpsdgvkl-rust_ring-0.12.1.drv’ failed with exit code 101
```
I'm not sure if it thinks I'm on an ELF platform. I haven't yet wrapped my head around `ring`'s [`build.rs`](https://github.com/briansmith/ring/blob/f024edf071a3de9fb57dce672dfaead2a3429896/build.rs).
