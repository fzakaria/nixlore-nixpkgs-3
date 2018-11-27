From: "fendor" <fendor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: can not start CS:GO
Date: Tue, 27 Nov 2018 21:07:51 +0000
Message-ID: <50604.c442217297@nixpkgs.nixlore.dev>
In-Reply-To: <50604@nixpkgs.nixlore.dev>
References: <50604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50604#issuecomment-442217297
X-GitHub-Login: fendor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the issue, it seems to be my mistake.

I created a symlink for `/lib64/ld...`, because some application that I was not able to patch needed it.
Apparently, steam also tries to use this `ld` which does in general not do what steam expects it to.
However, removing that symlink fixed the issue, also other issues I had with steam such as Friends List not working correctly and Store page was not showable.
