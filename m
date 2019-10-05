From: "vladmaraev" <vladmaraev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Sat, 05 Oct 2019 23:07:27 +0000
Message-ID: <65041.c538696638@nixpkgs.nixlore.dev>
In-Reply-To: <65041@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#issuecomment-538696638
X-GitHub-Login: vladmaraev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stites I forgot to add `LD_PRELOAD=/lib64/libcuda.so.1:/lib64/libnvidia-fatbinaryloader.so.418.74` before running python, and after adding this line it works, so I can run the model (hurray!). Thanks a lot.

The example I am running is not publicly available, but here is the minimal example that will work for this branch but won't work for https://github.com/NixOS/nixpkgs/commit/02648a6cc1816b7f0156a5a2b9dcee2c0fbd37cc:

```
torch.as_tensor([1,1], device='cuda')
```
