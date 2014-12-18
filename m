From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: make networking options configurable
Date: Thu, 18 Dec 2014 15:50:03 +0000
Message-ID: <5388.c67505231@nixpkgs.nixlore.dev>
In-Reply-To: <5388@nixpkgs.nixlore.dev>
References: <5388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5388#issuecomment-67505231
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree on the naming. would `virtualization.qemuNetworkingOptions` be more appropriate?
Your concern about `QEMU_NET_OPTS` is valid as well, but if you look closely, there is no space between that part and the rest of the `-net user ...` option. 

I can see 3 possible solutions:
- Split this option into multiple options, so we can identify the part that needs the `QEMU_NET_OPTS` part
- document that the last option will have `QEMU_NET_OPTS` appended.
- document that people should include the `QEMU_NET_OPTS` part somewhere in their config.

Splitting into multiple options is probably overkill, as this is a fairly advanced option anyway, so people probably understand what they're doing. The third option feels least hacky to me.

What would you suggest?
