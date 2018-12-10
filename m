From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudnn*_cudatoolkit*: use public NVIDIA mirror
Date: Mon, 10 Dec 2018 03:23:25 +0000
Message-ID: <31551.c445652051@nixpkgs.nixlore.dev>
In-Reply-To: <31551@nixpkgs.nixlore.dev>
References: <31551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31551#issuecomment-445652051
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome, I mentioned this a while ago. But if you want to do this on an older Nixpkgs hash this is what I did:

```sh
# 7.0.5
wget 'https://developer.download.nvidia.com/compute/redist/cudnn/v7.0.5/cudnn-9.0-linux-x64-v7.tgz'
wget 'https://developer.download.nvidia.com/compute/redist/cudnn/v7.0.5/cudnn-9.1-linux-x64-v7.tgz'
# 7.1.4
wget 'https://developer.download.nvidia.com/compute/redist/cudnn/v7.1.4/cudnn-9.2-linux-x64-v7.1.tgz'

# then use nix-store or nix-prefetch-url to load them to the /nix/store
nix-store --add-fixed sha256 ./cudnn-9.0-linux-x64-v7.tgz
nix-prefetch-url file:://$(pwd)/cudnn-9.0-linux-x64-v7.tgz
```
