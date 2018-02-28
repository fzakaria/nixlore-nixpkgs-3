From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 3.6 tensorflowWithCuda cannot be imported due to being unable to find libcublas.so.8.0
Date: Wed, 28 Feb 2018 10:18:50 +0000
Message-ID: <31027.c369193456@nixpkgs.nixlore.dev>
In-Reply-To: <31027@nixpkgs.nixlore.dev>
References: <31027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31027#issuecomment-369193456
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar When attempting to use the nixpkgs-unstable to acquire tensorflowWithCuda, this results in asking for cudnn. I got the correct cudnn. But the message suggests using:

```
nix-prefetch-url file://cudnn-9.0-linux-x64-v7.tgz
```

However this doesn't work. The `nix-prefetch-url` command doesn't understand this URL. Perhaps this it is too old. But is there a more guaranteed way to do this? The `file` header simply doesn't work.

---

Found:

```
nix-store --add-fixed sha256 ./cudnn-9.0-linux-x64-v7.tgz
```

But it is totally undocumented!

Not even sure how this interacts with the garbage collector. What make sure that these files are kept around, or not kept-around when we dont' need them?
