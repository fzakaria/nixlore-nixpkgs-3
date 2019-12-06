From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Fri, 06 Dec 2019 09:14:33 +0000
Message-ID: <65041.c562494789@nixpkgs.nixlore.dev>
In-Reply-To: <65041@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#issuecomment-562494789
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think 2947c23d21f4b9b68558620113f12b182ea78e26 should also be backported to 19.09? `magma` builds with CUDA on 19.09 fail with:
```
In file included from /nix/store/lzwx11791zlw77swqakrzjrkm5mz84cq-cudatoolkit-10.0.130/include/cuda_runtime.h:83,
                 from <command-line>:
/nix/store/lzwx11791zlw77swqakrzjrkm5mz84cq-cudatoolkit-10.0.130/include/crt/host_config.h:129:2: error: #error -- unsupported GNU version! gcc versions later than 7 are not supported!
 #error -- unsupported GNU version! gcc versions later than 7 are not supported!
  ^~~~~
```
