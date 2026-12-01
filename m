From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastflowlm: init at 1.0.16
Date: Tue, 01 Dec 2026 12:08:16 +0000
Message-ID: <513841.c7310703201@nixpkgs.nixlore.dev>
In-Reply-To: <513841@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841#issuecomment-7310703201
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201120816.NoxPeH_XnXCv1ATeJgxQhy9JMZe4b6tlrIe-t3itkOU@z>

Force pushed commits to update FastFlowLM to 1.0.14, and addressed some open review comments.

Also tested locally on AMD Ryzen AI 7 445 w/ Radeon 840M :heavy_check_mark:
```shell
$ sudo prlimit --pid $$ --memlock=unlimited

$ ./result/bin/xrt-smi examine                
System Configuration
  OS Name              : Linux
  Release              : 7.3.3
  Machine              : x86_64
  CPU Cores            : 12
  Memory               : 31406 MB
  Distribution         : NixOS 26.05 (Yarara)
  GLIBC                : 2.44
  Model                : XXXX
  BIOS Vendor          : LENOVO
  BIOS Version         : XXXXXXX
  Processor            : AMD Ryzen AI 7 445 w/ Radeon 840M

XRT
  Version              : 2.21.75
  Hash Date            : 1980-01-01 00:00:00
  amdxdna Version      : 7.3.3
  virtio-pci Version   : 7.3.3
  NPU Firmware Version : 1.1.2.64

Device(s) Present
|BDF             |Name                |
|----------------|--------------------|
|[0000:05:00.1]  |NPU Gorgon Point 3  |

$ ./result/bin/flm validate
[Linux]  Kernel: 7.3.3
[Linux]  NPU: /dev/accel/accel0 with 8 columns
[Linux]  NPU FW Version: 1.1.2.64
[Linux]  amdxdna version: 0.10
[Linux]  Memlock Limit: infinity
[Linux]  NPU platform: aie2p

$ ./result/bin/flm run qwen3:8b
[FLM]  Loading model: /home/aroussel/.config/flm/models/Qwen3-8B-NPU2
[FLM]  Chat format: hermes_json with reasoning
[FLM]  Model loaded in 4.04 s
[FLM]  Loading model: qwen3:8b
[FLM]  Type /? for help
>>> Bonjour FLM /no_think

[FLM]  Prefill chunk 1/1 with 20 tokens
[FLM]  Creating checkpoint at context length 20
<think>

</think>

Bonjour ! Comment puis-je vous aider aujourd'hui ? 😊

>>> 
```
We still need a NixOS module to raise the memlock limit, and to set up access to `/dev/accel/accel*`

I will continue tomorrow.
