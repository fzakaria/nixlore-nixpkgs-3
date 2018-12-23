From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: fix unprivileged sandbox build
Date: Sun, 23 Dec 2018 09:18:34 +0000
Message-ID: <52672.c449624069@nixpkgs.nixlore.dev>
In-Reply-To: <52672@nixpkgs.nixlore.dev>
References: <52672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52672#issuecomment-449624069
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changing the `/nix` prefix is not required when the host system supports usernamespaces, which is what I do here. This works on debian and ubuntu-based systems.

- Breaking the hash is what I want to avoid, since I want to use the these machines for testing nixpkgs/cross-compilation. 
- Disabling those tests conditionally will result in bit-rot when coreutils is upgraded
- Execution in qemu requires access to /dev/kvm to get decent performance, which is not the default on most linux distribution
