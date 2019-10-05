From: "vladmaraev" <vladmaraev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Sat, 05 Oct 2019 08:35:30 +0000
Message-ID: <65041.c538629994@nixpkgs.nixlore.dev>
In-Reply-To: <65041@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#issuecomment-538629994
X-GitHub-Login: vladmaraev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I run:
```
nix-shell   -I nixpkgs=/home/vlad/nixpkgs \
   -p '(python37.withPackages (ps: [ps.pytorchWithCuda]))' \
  --run 'python -c "import torch; print(torch.__version__); import platform; print(platform.platform()); print(torch.cuda.is_available());";'
1.2.0
Linux-5.0.17-200.fc29.x86_64-x86_64-with-fedora-29-Twenty_Nine
False
```

So it builds but CUDA is not available.
