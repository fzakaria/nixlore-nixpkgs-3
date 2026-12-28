From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig.fetchDeps: fix fetching in Darwin sandbox
Date: Mon, 28 Dec 2026 13:44:12 +0000
Message-ID: <606006.c8152237599@nixpkgs.nixlore.dev>
In-Reply-To: <606006@nixpkgs.nixlore.dev>
References: <606006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606006#issuecomment-8152237599
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f30609a`](https://github.com/Defelo/nixpkgs-review-gha/commit/f30609a21623c2f1c38db22c75e1982bf927f2fd))

Command: `nixpkgs-review pr 606006 -p river.zigDeps  -p anyzig.zigDeps  -p anyzls.zigDeps  -p bold.zigDeps  -p cubyz.zigDeps  -p fast-cli-zig.zigDeps  -p flow-control.zigDeps  -p gameconf.zigDeps  -p herdr.zigDeps  -p herdr-core.zigDeps  -p herdr-desktop.zigDeps  -p lsr.zigDeps  -p ly.zigDeps  -p minizign.zigDeps  -p ncdu.zigDeps  -p odiff.zigDeps  -p oxwm.zigDeps  -p rhine.zigDeps  -p superhtml.zigDeps  -p zf.zigDeps  -p zig-zlint.zigDeps  -p zigfetch.zigDeps  -p ziggity.zigDeps  -p zmx.zigDeps  -p ztags.zigDeps  -p zls_0_14.zigDeps  -p zls_0_15.zigDeps  -p zls_0_16.zigDeps  -p zls_0_17.zigDeps --build-args='--rebuild'`
Commit: [`ecd12795d364144e02b189cdcc3e19d79d6cd9f0`](https://github.com/NixOS/nixpkgs/commit/ecd12795d364144e02b189cdcc3e19d79d6cd9f0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ecd12795d364144e02b189cdcc3e19d79d6cd9f0..pull/606006/head))
Merge: [`b62f54cd4b5312b081e7c71353bec0d2f220f601`](https://github.com/NixOS/nixpkgs/commit/b62f54cd4b5312b081e7c71353bec0d2f220f601)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/52302304138/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/sysc2z9f8c3n87mjrxhlm8q1phk422pd-herdr-0.9.5-zig-deps \
  /nix/store/d53zj6jd7xxx5nq0a42bis6zrfrgpgq5-herdr-desktop-0.1.21-zig-deps \
  /nix/store/gji038zi8fipps80bvbvlaqvhjwslk9n-cubyz-0.4.2-zig-deps \
  /nix/store/flsh3vf5iih645pl2nw1rajv474z8i89-ziggity-0.70.0-zig-deps \
  /nix/store/k1wkgyvai143yb033mc27jprhwhbwmnq-zigfetch-0.32.0-zig-deps \
  /nix/store/bgnrk51ii3kx1an2mrz1cgv0ai1zc9na-flow-control-0.7.2-zig-deps \
  /nix/store/5dszlgk3h24g5z3h7k3hz7nn83clg04z-fast-cli-zig-0.3.10-zig-deps \
  /nix/store/yddml5jc7nb9qbkfsdv4zzn49xkri0s4-odiff-4.5.1-zig-deps \
  /nix/store/pynm7qh87cv4aspvp1jwhyg07xdkzamc-ly-1.5.1-zig-deps \
  /nix/store/5xdhrdxi9bikb9yl0ay1mq096655s29w-zls-0.16.1-zig-deps \
  /nix/store/2r19g2bxmvlcykq2qni0096s6q4ghkag-lsr-1.0.0-unstable-2026-05-25-zig-deps \
  /nix/store/n3parv2igf9sdvzjzy5f1mgg4sv11dha-rhine-0.5.0-zig-deps \
  /nix/store/rzlwdlbb6v5nvivwhcgkxiqglaqm9dnh-zls-0.14.0-zig-deps \
  /nix/store/7dfx9mdlf6l4z00r98xllsikzdnv5jgx-bold-0.2.0-unstable-2025-07-22-zig-deps \
  /nix/store/8sif1djwn4pp177wg6qca7k7glghbry9-oxwm-0.13.0-zig-deps \
  /nix/store/2h4wrzyifhj7rif8b5l37jig1qk0l04s-herdr-core-0.1.23-zig-deps \
  /nix/store/mall3m7y5az2ckk99xq04xhzvvlhbfyp-zig-zlint-0.10.0-zig-deps \
  /nix/store/1n990g0k74wrn0swsdy65n5a3c4vd07p-anyzig-2026_11_12-zig-deps \
  /nix/store/cv2fancp8i6wfjz2d4jfd7rhiq5c2p0a-superhtml-0.7.1-zig-deps \
  /nix/store/5y8sila1x44kvc3xbz6gyan435ss0p74-minizign-0.2.1-zig-deps \
  /nix/store/qy3glh2wklpcd8dr3h0gl02cpf3rlpkh-zmx-1.0.2-zig-deps \
  /nix/store/g13ds8pxyq1w2051di1bskd4hx5f9vq6-ztags-1.0.3-zig-deps \
  /nix/store/xklrcnnjkgzw07sgk8picdhhcalcxwqq-zf-0.11.0-zig-deps \
  /nix/store/5g2xz1l6865yxccnfj365m3adxszsk30-zls-0.17.1-zig-deps \
  /nix/store/p5byym0s4sdsl9s74sv1sk8r7alvp009-zls-0.15.1-zig-deps \
  /nix/store/fql51f9q7vl015yqhk1ibivap9jxs7wp-ncdu-2.13.0-zig-deps \
  /nix/store/jlb0n0g5c9ibkm8nhjk97xknih94zya6-gameconf-1.0.0-zig-deps \
  /nix/store/6yr0ivra4fykqyvbpx39acngwqh0myhi-river-0.5.2-zig-deps
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/k1wkgyvai143yb033mc27jprhwhbwmnq-zigfetch-0.32.0-zig-deps \
  /nix/store/qy3glh2wklpcd8dr3h0gl02cpf3rlpkh-zmx-1.0.2-zig-deps \
  /nix/store/jlb0n0g5c9ibkm8nhjk97xknih94zya6-gameconf-1.0.0-zig-deps \
  /nix/store/2r19g2bxmvlcykq2qni0096s6q4ghkag-lsr-1.0.0-unstable-2026-05-25-zig-deps \
  /nix/store/cv2fancp8i6wfjz2d4jfd7rhiq5c2p0a-superhtml-0.7.1-zig-deps \
  /nix/store/xklrcnnjkgzw07sgk8picdhhcalcxwqq-zf-0.11.0-zig-deps \
  /nix/store/rzlwdlbb6v5nvivwhcgkxiqglaqm9dnh-zls-0.14.0-zig-deps \
  /nix/store/mall3m7y5az2ckk99xq04xhzvvlhbfyp-zig-zlint-0.10.0-zig-deps \
  /nix/store/p5byym0s4sdsl9s74sv1sk8r7alvp009-zls-0.15.1-zig-deps \
  /nix/store/bgnrk51ii3kx1an2mrz1cgv0ai1zc9na-flow-control-0.7.2-zig-deps \
  /nix/store/d53zj6jd7xxx5nq0a42bis6zrfrgpgq5-herdr-desktop-0.1.21-zig-deps \
  /nix/store/sysc2z9f8c3n87mjrxhlm8q1phk422pd-herdr-0.9.5-zig-deps \
  /nix/store/gji038zi8fipps80bvbvlaqvhjwslk9n-cubyz-0.4.2-zig-deps \
  /nix/store/flsh3vf5iih645pl2nw1rajv474z8i89-ziggity-0.70.0-zig-deps \
  /nix/store/yddml5jc7nb9qbkfsdv4zzn49xkri0s4-odiff-4.5.1-zig-deps \
  /nix/store/1n990g0k74wrn0swsdy65n5a3c4vd07p-anyzig-2026_11_12-zig-deps \
  /nix/store/5g2xz1l6865yxccnfj365m3adxszsk30-zls-0.17.1-zig-deps \
  /nix/store/n3parv2igf9sdvzjzy5f1mgg4sv11dha-rhine-0.5.0-zig-deps \
  /nix/store/8sif1djwn4pp177wg6qca7k7glghbry9-oxwm-0.13.0-zig-deps \
  /nix/store/pynm7qh87cv4aspvp1jwhyg07xdkzamc-ly-1.5.1-zig-deps \
  /nix/store/7dfx9mdlf6l4z00r98xllsikzdnv5jgx-bold-0.2.0-unstable-2025-07-22-zig-deps \
  /nix/store/5dszlgk3h24g5z3h7k3hz7nn83clg04z-fast-cli-zig-0.3.10-zig-deps \
  /nix/store/6yr0ivra4fykqyvbpx39acngwqh0myhi-river-0.5.2-zig-deps \
  /nix/store/5y8sila1x44kvc3xbz6gyan435ss0p74-minizign-0.2.1-zig-deps \
  /nix/store/5xdhrdxi9bikb9yl0ay1mq096655s29w-zls-0.16.1-zig-deps \
  /nix/store/2h4wrzyifhj7rif8b5l37jig1qk0l04s-herdr-core-0.1.23-zig-deps \
  /nix/store/g13ds8pxyq1w2051di1bskd4hx5f9vq6-ztags-1.0.3-zig-deps \
  /nix/store/fql51f9q7vl015yqhk1ibivap9jxs7wp-ncdu-2.13.0-zig-deps
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/d53zj6jd7xxx5nq0a42bis6zrfrgpgq5-herdr-desktop-0.1.21-zig-deps \
  /nix/store/sysc2z9f8c3n87mjrxhlm8q1phk422pd-herdr-0.9.5-zig-deps \
  /nix/store/2h4wrzyifhj7rif8b5l37jig1qk0l04s-herdr-core-0.1.23-zig-deps \
  /nix/store/yddml5jc7nb9qbkfsdv4zzn49xkri0s4-odiff-4.5.1-zig-deps \
  /nix/store/g13ds8pxyq1w2051di1bskd4hx5f9vq6-ztags-1.0.3-zig-deps \
  /nix/store/qy3glh2wklpcd8dr3h0gl02cpf3rlpkh-zmx-1.0.2-zig-deps \
  /nix/store/6yr0ivra4fykqyvbpx39acngwqh0myhi-river-0.5.2-zig-deps \
  /nix/store/mall3m7y5az2ckk99xq04xhzvvlhbfyp-zig-zlint-0.10.0-zig-deps \
  /nix/store/xklrcnnjkgzw07sgk8picdhhcalcxwqq-zf-0.11.0-zig-deps \
  /nix/store/bgnrk51ii3kx1an2mrz1cgv0ai1zc9na-flow-control-0.7.2-zig-deps \
  /nix/store/flsh3vf5iih645pl2nw1rajv474z8i89-ziggity-0.70.0-zig-deps \
  /nix/store/1n990g0k74wrn0swsdy65n5a3c4vd07p-anyzig-2026_11_12-zig-deps \
  /nix/store/gji038zi8fipps80bvbvlaqvhjwslk9n-cubyz-0.4.2-zig-deps \
  /nix/store/n3parv2igf9sdvzjzy5f1mgg4sv11dha-rhine-0.5.0-zig-deps \
  /nix/store/rzlwdlbb6v5nvivwhcgkxiqglaqm9dnh-zls-0.14.0-zig-deps \
  /nix/store/fql51f9q7vl015yqhk1ibivap9jxs7wp-ncdu-2.13.0-zig-deps \
  /nix/store/k1wkgyvai143yb033mc27jprhwhbwmnq-zigfetch-0.32.0-zig-deps \
  /nix/store/5y8sila1x44kvc3xbz6gyan435ss0p74-minizign-0.2.1-zig-deps \
  /nix/store/5dszlgk3h24g5z3h7k3hz7nn83clg04z-fast-cli-zig-0.3.10-zig-deps \
  /nix/store/jlb0n0g5c9ibkm8nhjk97xknih94zya6-gameconf-1.0.0-zig-deps \
  /nix/store/7dfx9mdlf6l4z00r98xllsikzdnv5jgx-bold-0.2.0-unstable-2025-07-22-zig-deps \
  /nix/store/cv2fancp8i6wfjz2d4jfd7rhiq5c2p0a-superhtml-0.7.1-zig-deps \
  /nix/store/5g2xz1l6865yxccnfj365m3adxszsk30-zls-0.17.1-zig-deps \
  /nix/store/5xdhrdxi9bikb9yl0ay1mq096655s29w-zls-0.16.1-zig-deps \
  /nix/store/2r19g2bxmvlcykq2qni0096s6q4ghkag-lsr-1.0.0-unstable-2026-05-25-zig-deps \
  /nix/store/pynm7qh87cv4aspvp1jwhyg07xdkzamc-ly-1.5.1-zig-deps \
  /nix/store/8sif1djwn4pp177wg6qca7k7glghbry9-oxwm-0.13.0-zig-deps \
  /nix/store/p5byym0s4sdsl9s74sv1sk8r7alvp009-zls-0.15.1-zig-deps
```
---
### `x86_64-linux`

  :white_check_mark: 28 packages built:

- bold.zigDeps
- fast-cli-zig.zigDeps
- flow-control.zigDeps
- gameconf.zigDeps
- cubyz.zigDeps
- anyzig.zigDeps
- herdr.zigDeps
- lsr.zigDeps
- ly.zigDeps
- minizign.zigDeps
- ncdu.zigDeps
- odiff.zigDeps
- oxwm.zigDeps
- rhine.zigDeps
- river.zigDeps
- superhtml.zigDeps
- zf.zigDeps
- zig-zlint.zigDeps
- zigfetch.zigDeps
- ziggity.zigDeps
- herdr-desktop.zigDeps
- zls_0_15.zigDeps
- zls_0_16.zigDeps
- zls_0_14.zigDeps
- zmx.zigDeps
- ztags.zigDeps
- herdr-core.zigDeps
- zls_0_17.zigDeps

---
### `aarch64-linux`

  :white_check_mark: 28 packages built:

- bold.zigDeps
- fast-cli-zig.zigDeps
- flow-control.zigDeps
- gameconf.zigDeps
- cubyz.zigDeps
- anyzig.zigDeps
- herdr.zigDeps
- lsr.zigDeps
- ly.zigDeps
- minizign.zigDeps
- ncdu.zigDeps
- odiff.zigDeps
- oxwm.zigDeps
- rhine.zigDeps
- river.zigDeps
- superhtml.zigDeps
- zf.zigDeps
- zig-zlint.zigDeps
- zigfetch.zigDeps
- ziggity.zigDeps
- herdr-core.zigDeps
- zls_0_15.zigDeps
- zls_0_16.zigDeps
- zls_0_17.zigDeps
- zmx.zigDeps
- ztags.zigDeps
- herdr-desktop.zigDeps
- zls_0_14.zigDeps

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 28 packages built:

- anyzig.zigDeps
- bold.zigDeps
- cubyz.zigDeps
- fast-cli-zig.zigDeps
- flow-control.zigDeps
- gameconf.zigDeps
- herdr-core.zigDeps
- herdr-desktop.zigDeps
- herdr.zigDeps
- lsr.zigDeps
- ly.zigDeps
- minizign.zigDeps
- ncdu.zigDeps
- odiff.zigDeps
- oxwm.zigDeps
- rhine.zigDeps
- river.zigDeps
- superhtml.zigDeps
- zf.zigDeps
- zig-zlint.zigDeps
- zigfetch.zigDeps
- ziggity.zigDeps
- zls_0_14.zigDeps
- zls_0_15.zigDeps
- zls_0_16.zigDeps
- zls_0_17.zigDeps
- zmx.zigDeps
- ztags.zigDeps
