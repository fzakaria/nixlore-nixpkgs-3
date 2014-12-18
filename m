From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: make networking options configurable
Date: Thu, 18 Dec 2014 15:31:45 +0000
Message-ID: <5388.c67502177@nixpkgs.nixlore.dev>
In-Reply-To: <5388@nixpkgs.nixlore.dev>
References: <5388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5388#issuecomment-67502177
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem I see is that `virtualisation.networkingSection` is too generic for qemu-only options. Also `\${QEMU_NET_OPTS:+,$QEMU_NET_OPTS}` should be there regardless of the nixos config in my opinion.
