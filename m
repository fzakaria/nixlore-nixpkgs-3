From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: fix CUDA build
Date: Sun, 27 Dec 2026 23:06:44 +0000
Message-ID: <608174.rc5068961401@nixpkgs.nixlore.dev>
In-Reply-To: <608174.patch.3333c181f624@nixpkgs.nixlore.dev>
References: <608174@nixpkgs.nixlore.dev> <608174.patch.3333c181f624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608174#discussion_r5068961401
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227230644.LYSw63WWxzdu4Xlaz5JwJrqN0HlkyO855i7uJW_8Zzk@z>

> diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix

```suggestion
      nvtx # nvtx3/nvToolsExt.h
```
Without this the build fails for me, around 90%:
```
/build/source/onnxruntime/contrib_ops/cuda/moe/qmoe_offload.cc:27:10: fatal error: nvtx3/nvToolsExt.h: No such file or directory
       27 | #include <nvtx3/nvToolsExt.h>
          |          ^~~~~~~~~~~~~~~~~~~~
```
