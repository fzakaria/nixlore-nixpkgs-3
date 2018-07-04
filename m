From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 3.6 tensorflowWithCuda cannot be imported due to being unable to find libcublas.so.8.0
Date: Wed, 04 Jul 2018 08:13:39 +0000
Message-ID: <31027.c402400683@nixpkgs.nixlore.dev>
In-Reply-To: <31027@nixpkgs.nixlore.dev>
References: <31027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31027#issuecomment-402400683
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @abbradar I found out that is in fact possible to fetch cuDNN software automatically:

https://gist.github.com/CMCDragonkai/02ebcb6a5cdadcbdf6bc4ee15dac6f1b

Example:

```
# 7.0.5
wget 'https://developer.download.nvidia.com/compute/redist/cudnn/v7.0.5/cudnn-9.0-linux-x64-v7.tgz'
wget 'https://developer.download.nvidia.com/compute/redist/cudnn/v7.0.5/cudnn-9.1-linux-x64-v7.tgz'
# 7.1.4
wget 'https://developer.download.nvidia.com/compute/redist/cudnn/v7.1.4/cudnn-9.0-linux-x64-v7.1.tgz'
wget 'https://developer.download.nvidia.com/compute/redist/cudnn/v7.1.4/cudnn-9.2-linux-x64-v7.1.tgz'
```

The links don't appear to be documented officially, but I found it somewhere else, and it has been working since August 2017. If this were to keep working, perhaps we can avoid needing the user to sign up to acquire the software and just download it directly?

Of course to really make it robust, we need upstream mirroring via ipfs...
