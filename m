From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-graphics-compiler: 2.42.6 -> 2.43.9, intel-compute-runtime: 26.40.40196.8 -> 26.44.40734.8
Date: Sat, 26 Dec 2026 10:41:33 +0000
Message-ID: <604630.r6513918675@nixpkgs.nixlore.dev>
In-Reply-To: <604630@nixpkgs.nixlore.dev>
References: <604630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604630#pullrequestreview-6513918675
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested `llama-cpp-sycl` with a pair of B70s. LGTM.

llama-bench output (this PR)
```
○ bwrap --dev-bind / / --bind /nix/store/lywfqr0vcsiv3x37y0541m1lqps0vxyf-intel-compute-runtime-26.44.40734.8 $(readlink -f /run/opengl-driver) /nix/store/w6xx4ypy29dxnprakmv11jn4wjl75mg1-llama-cpp-1.2.0/bin/llama-bench -hf unsloth/Qwen3.5-0.8B-MTP-GGUF:Q8_0
Found 2 SYCL devices:
|  |                   |                                       |       |Max    |        |Max  |Global |                     |
|  |                   |                                       |       |compute|Max work|sub  |mem    |                     |
|ID|        Device Type|                                   Name|Version|units  |group   |group|size   |       Driver version|
|--|-------------------|---------------------------------------|-------|-------|--------|-----|-------|---------------------|
| 0| [level_zero:gpu:0]|             Intel Arc Pro B70 Graphics|   20.2|    256|    1024|   32| 34242M|           1.18.40734|
| 1| [level_zero:gpu:1]|             Intel Arc Pro B70 Graphics|   20.2|    256|    1024|   32| 34242M|           1.18.40734|
SYCL Optimization Feature:
|ID|        Device Type|Reorder|
|--|-------------------|-------|
| 0| [level_zero:gpu:0]|      Y|
| 1| [level_zero:gpu:1]|      Y|
load_backend: loaded SYCL backend from /nix/store/w6xx4ypy29dxnprakmv11jn4wjl75mg1-llama-cpp-1.2.0/bin/libggml-sycl.so
load_backend: loaded CPU backend from /nix/store/w6xx4ypy29dxnprakmv11jn4wjl75mg1-llama-cpp-1.2.0/bin/libggml-cpu-zen4.so
| model                          |       size |     params | backend    | ngl |            test |                  t/s |
| ------------------------------ | ---------: | ---------: | ---------- | --: | --------------: | -------------------: |
| qwen35 0.8B Q8_0               | 784.52 MiB |   772.85 M | SYCL       |  -1 |           pp512 |   11846.17 ± 1907.71 |
| qwen35 0.8B Q8_0               | 784.52 MiB |   772.85 M | SYCL       |  -1 |           tg128 |        391.09 ± 0.39 |

build: 7b923e6 (13368)
```
llama-bench output (master)
```
○ bwrap --dev-bind / / --bind /nix/store/q8jvv2flm8kzxlw5wbambf5gs9a8h6g8-intel-compute-runtime-26.40.40196.8 $(readlink -f /run/opengl-driver) /nix/store/w6xx4ypy29dxnprakmv11jn4wjl75mg1-llama-cpp-1.2.0/bin/llama-bench -hf unsloth/Qwen3.5-0.8B-MTP-GGUF:Q8_0
Found 2 SYCL devices:
|  |                   |                                       |       |Max    |        |Max  |Global |                     |
|  |                   |                                       |       |compute|Max work|sub  |mem    |                     |
|ID|        Device Type|                                   Name|Version|units  |group   |group|size   |       Driver version|
|--|-------------------|---------------------------------------|-------|-------|--------|-----|-------|---------------------|
| 0| [level_zero:gpu:0]|             Intel Arc Pro B70 Graphics|   20.2|    256|    1024|   32| 34242M|           1.18.40196|
| 1| [level_zero:gpu:1]|             Intel Arc Pro B70 Graphics|   20.2|    256|    1024|   32| 34242M|           1.18.40196|
SYCL Optimization Feature:
|ID|        Device Type|Reorder|
|--|-------------------|-------|
| 0| [level_zero:gpu:0]|      Y|
| 1| [level_zero:gpu:1]|      Y|
load_backend: loaded SYCL backend from /nix/store/w6xx4ypy29dxnprakmv11jn4wjl75mg1-llama-cpp-1.2.0/bin/libggml-sycl.so
load_backend: loaded CPU backend from /nix/store/w6xx4ypy29dxnprakmv11jn4wjl75mg1-llama-cpp-1.2.0/bin/libggml-cpu-zen4.so
| model                          |       size |     params | backend    | ngl |            test |                  t/s |
| ------------------------------ | ---------: | ---------: | ---------- | --: | --------------: | -------------------: |
| qwen35 0.8B Q8_0               | 784.52 MiB |   772.85 M | SYCL       |  -1 |           pp512 |   11916.25 ± 2018.23 |
| qwen35 0.8B Q8_0               | 784.52 MiB |   772.85 M | SYCL       |  -1 |           tg128 |        390.94 ± 0.33 |

build: 7b923e6 (13368)
```

Reviewed-by: recutita <recutita@users.noreply.github.com>
