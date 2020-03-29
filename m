From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/azure: improve azure module, add new maintainer scripts/examples/demo
Date: Sun, 29 Mar 2020 20:07:22 +0000
Message-ID: <78827.c605692614@nixpkgs.nixlore.dev>
In-Reply-To: <78827@nixpkgs.nixlore.dev>
References: <78827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78827#issuecomment-605692614
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see any options to use the disk command for upload, however, you can upload to blob then use blob url to create disk
```
        az disk create -g MyResourceGroup -n MyDisk --source
        https://vhd1234.blob.core.windows.net/vhds/osdisk1234.vhd
```
