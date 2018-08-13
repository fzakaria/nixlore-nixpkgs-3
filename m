From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zswap: loading modules to late
Date: Mon, 13 Aug 2018 03:16:19 +0000
Message-ID: <44901.c412398453@nixpkgs.nixlore.dev>
In-Reply-To: <44901@nixpkgs.nixlore.dev>
References: <44901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44901#issuecomment-412398453
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh. I guess what can happen then is the kernel can request module loading even before the initrd init script is running. And the probable reason why that doesn't work in NixOS is the initrd doesn't contain a `/sbin/modprobe` which is what the kernel tries to execute.
