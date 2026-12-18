From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve.mkDerivation: export the correct overrideAttrs
Date: Fri, 18 Dec 2026 17:17:43 +0000
Message-ID: <603305.c7847895672@nixpkgs.nixlore.dev>
In-Reply-To: <603305@nixpkgs.nixlore.dev>
References: <603305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603305#issuecomment-7847895672
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tejing thanks for taking a look

I'm quoting in the eval error from logs just in case they poof before I get to this:

```
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'pihole-unresholved-6.6'
         whose name attribute is located at /nix/store/a9997qizavpfgaqqdpkjfm2ymw4gb19w-source/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'preFixup' of derivation 'pihole-unresholved-6.6'
         at /nix/store/a9997qizavpfgaqqdpkjfm2ymw4gb19w-source/pkgs/by-name/pi/pihole/package.nix:255:5:
          254|     # Resholve can't fix the hardcoded absolute paths, so substitute them before resholving
          255|     preFixup = ''
             |     ^
          256|       scriptsDir=$out/share/pihole

       error: attribute 'preFixup' missing
       at /nix/store/a9997qizavpfgaqqdpkjfm2ymw4gb19w-source/pkgs/by-name/pi/pihole/package.nix:262:7:
          261|     ''
          262|     + old.preFixup;
             |       ^
          263|
Command exited with non-zero status 1
Chunk 07 on aarch64-linux done [519100KB max resident, 0m 3.01ss elapsed] nix-env -f /nix/store/a9997qizavpfgaqqdpkjfm2ymw4gb19w-source/ci/eval/chunk.nix --eval-system aarch64-linux --option restrict-eval true --option allow-import-from-derivation false --query --available --out-path --json --meta --show-trace --arg chunkSize 8000 --arg myChunk 07 --arg preEvalFile /nix/store/929b2byvignwswxy5j81ax0dk642scbw-pre-eval/result.json --arg systems [ "aarch64-linux" ] --arg includeBroken false --argstr extraNixpkgsConfigJson {} -I /nix/store/a9997qizavpfgaqqdpkjfm2ymw4gb19w-source -I /nix/store/929b2byvignwswxy5j81ax0dk642scbw-pre-eval/result.json
Evaluation failed with exit code 1
Terminated                 seq -w 0 "$seq_end" | xargs -I{} -P"$cores" /nix/store/ss75vg46yy1qy8y5jn9a47j3jyrddjp2-single-chunk "$chunkSize" {} "$evalSystem" "$chunkOutputDir" "$preEvalFile"
error: Cannot build '/nix/store/hkadzbhzqzwd7yg1lgq3m6a22lhakwv6-nixpkgs-eval-aarch64-linux.drv'.
       Reason: builder failed with exit code 143.
       Output paths:
         /nix/store/g1yby4s0w6qf085w1hww9bb53fj4l705-nixpkgs-eval-aarch64-linux
       Last 25 log lines:
       >            36|
       >            37|   strict = derivationStrict drvAttrs;
       >              |            ^
       >            38|
       >
       >        … while evaluating derivation 'pihole-unresholved-6.6'
       >          whose name attribute is located at /nix/store/a9997qizavpfgaqqdpkjfm2ymw4gb19w-source/pkgs/stdenv/generic/make-derivation.nix:651:11
       >
       >        … while evaluating attribute 'preFixup' of derivation 'pihole-unresholved-6.6'
       >          at /nix/store/a9997qizavpfgaqqdpkjfm2ymw4gb19w-source/pkgs/by-name/pi/pihole/package.nix:255:5:
       >           254|     # Resholve can't fix the hardcoded absolute paths, so substitute them before resholving
       >           255|     preFixup = ''
       >              |     ^
       >           256|       scriptsDir=$out/share/pihole
       >
       >        error: attribute 'preFixup' missing
       >        at /nix/store/a9997qizavpfgaqqdpkjfm2ymw4gb19w-source/pkgs/by-name/pi/pihole/package.nix:262:7:
       >           261|     ''
       >           262|     + old.preFixup;
       >              |       ^
       >           263|
       > Command exited with non-zero status 1
       > Chunk 07 on aarch64-linux done [519100KB max resident, 0m 3.01ss elapsed] nix-env -f /nix/store/a9997qizavpfgaqqdpkjfm2ymw4gb19w-source/ci/eval/chunk.nix --eval-system aarch64-linux --option restrict-eval true --option allow-import-from-derivation false --query --available --out-path --json --meta --show-trace --arg chunkSize 8000 --arg myChunk 07 --arg preEvalFile /nix/store/929b2byvignwswxy5j81ax0dk642scbw-pre-eval/result.json --arg systems [ "aarch64-linux" ] --arg includeBroken false --argstr extraNixpkgsConfigJson {} -I /nix/store/a9997qizavpfgaqqdpkjfm2ymw4gb19w-source -I /nix/store/929b2byvignwswxy5j81ax0dk642scbw-pre-eval/result.json
       > Evaluation failed with exit code 1
       > Terminated                 seq -w 0 "$seq_end" | xargs -I{} -P"$cores" /nix/store/ss75vg46yy1qy8y5jn9a47j3jyrddjp2-single-chunk "$chunkSize" {} "$evalSystem" "$chunkOutputDir" "$preEvalFile"
```
