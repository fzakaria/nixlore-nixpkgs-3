From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireguard module issue / upgrade 18.09 -> 19.03
Date: Mon, 01 Mar 2021 18:51:35 +0000
Message-ID: <56040.c788184762@nixpkgs.nixlore.dev>
In-Reply-To: <56040@nixpkgs.nixlore.dev>
References: <56040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56040#issuecomment-788184762
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> location 1 will no longer work due to the kernel version mismatch

@kirelagin What do you mean by "no longer work"? Woudn't location 1 point to the new kernel, which supposedly has the module?

**EDIT**: I think I understand. The TLDR is that you can't upgrade the kernel and enable a module at the same time. The reason is that  the module is added to the `current-system`, and since `booted-system != current-system`, the `current-system` won't see the module.
