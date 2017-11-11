From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam can't find 32-bit libraries
Date: Sat, 11 Nov 2017 12:22:12 +0000
Message-ID: <31384.c343661057@nixpkgs.nixlore.dev>
In-Reply-To: <31384@nixpkgs.nixlore.dev>
References: <31384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31384#issuecomment-343661057
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that the runtime itself indeed didn't change. What has indeed changed are only scripts:
```
6871a6872
> 7365eb38c1b3174208437f48c93fe4a45a5dd2dd44493a5392f8ed84ee08453e  /home/shlomo/.local/share/Steam/ubuntu12_32/steam-runtime/version.txt
7642a7644
> 7fd43763227e47f5a16ddad3ecfb1262ad6f368cac44a99da531a665856bfb7e  /home/shlomo/.local/share/Steam/ubuntu12_32/steam-runtime/run.sh
8152a8155
> 88bdfa49721c65b90bfc716b6de37f359ff70516232cdcff1ca3cb54b85d1f38  /home/shlomo/.local/share/Steam/ubuntu12_32/steam-runtime/checksum
12094d12096
< ca36f06a51df38f21bdab63466de90d11a6b9fc3ad2ed056ebd7b68ae33da4a5  /home/shlomo/.local/share/Steam/ubuntu12_32/steam-runtime/checksum
12965a12968
> d875c55813c08c18be2b0e89c8ce104ce37efe59392cc10b80171f14dfb90575  /home/shlomo/.local/share/Steam/ubuntu12_32/steam-runtime/README.txt
14097d14099
< eb89ebe7c37a3b201c74b4b3c3da002c23139254893369485cb8ff02e8db6028  /home/shlomo/.local/share/Steam/ubuntu12_32/steam-runtime/run.sh
14398d14399
< f1df9b8139fdf0ba9e06e2da090b203419fd276f21c34fffc990c6ecb90f3f4b  /home/shlomo/.local/share/Steam/ubuntu12_32/steam-runtime/version.txt
15083d15083
< fd106311f68906c6aee44d5c0e004100a39e4e21cf51cf2bd658d164f3deccdd  /home/shlomo/.local/share/Steam/ubuntu12_32/steam-runtime/README.txt
```
Therefore I suppose we can keep our Runtime to have more control and make `run.sh` to fulfill what's required for Beta.
