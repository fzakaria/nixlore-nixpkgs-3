From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Avoid kernel sources reference in a kernel module closure
Date: Thu, 18 Jan 2018 14:58:08 +0000
Message-ID: <34006.c358671421@nixpkgs.nixlore.dev>
In-Reply-To: <34006@nixpkgs.nixlore.dev>
References: <34006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34006#issuecomment-358671421
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg This `.o` is used to create `.ko`, so I suppose the string present in `.ko` comes from this `.o`. But I don't know why gcc put a link to a header in a `.o`.

Another point: I'm also building this kernel module with Nix by using Ubuntu kernel headers. In this case, the `.ko` contains a relative path to this header `include/linux/uaccess.h`, while when I build it with Nix kernel header, the path is absolute.
