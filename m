From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Thu, 08 Aug 2019 16:21:15 +0000
Message-ID: <65041.c519589060@nixpkgs.nixlore.dev>
In-Reply-To: <65041@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#issuecomment-519589060
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pytorch/pytorch/releases/tag/v1.2.0

Looks like they skipped the 1.1.1 release. I'll update this PR for pytorch-1.2.0.

*Update:* unfortunately, pytorch-1.2.0 brings back the NCCL issues.

Here is the build matrix I am working with:

| **Python-3.6.9 support**            | pytorch-v1.1.0     | pytorch-v1.2.0     |
| ----------------------------------- | ------------------ | ------------------ |
| vanilla                             | :heavy_check_mark: | :heavy_check_mark: |
| mkl+mkldnn                          | :heavy_check_mark: | :heavy_check_mark: |
| openMPI                             | :heavy_check_mark: | :heavy_check_mark: |
| FBGEMM                              | :x:                | :heavy_check_mark: |
| Full CPU (all above)*               | :heavy_check_mark: | :heavy_check_mark: |
| Full CPU + NamedTensors + Binaries  | :grey_exclamation: | :heavy_check_mark: |
| CUDA                                | :heavy_check_mark: | :heavy_check_mark: |
| CUDA+NCCL                           | :heavy_check_mark: | :heavy_check_mark: |
| CUDA+NCCL+openMPI                   | :heavy_check_mark: | :heavy_check_mark: |
| CUDA+NCCL+openMPI+mkl               | :heavy_check_mark: | :heavy_check_mark: |
| Full CUDA (all above)*              | :heavy_check_mark: | :heavy_check_mark: |
| Full CUDA + NamedTensors + Binaries | :grey_exclamation: | :heavy_check_mark: |                                                                                                                      
                                                                                                                                                                                                                    
The ":grey_exclamation:" means that namedtensors and binaries weren't attempted in pytorch-v1.1.0.                                                                                                                  
                                                                                                                                                                                                                    
The "*" implies that FBGEMM is not included in any of the "Full" builds in pytorch-v1.1.0, but is included for all of pytorch-v1.2.0                                                                                
                                                                                                                                                

I've also started including previously ignored tests for pytorch-1.2.0. It looks like we can get away with only disabling `utils` which relies on making a git-clone.
