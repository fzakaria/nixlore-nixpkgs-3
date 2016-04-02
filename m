From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux config: enable the Yama LSM
Date: Sat, 02 Apr 2016 22:30:41 +0000
Message-ID: <14392.c204813402@nixpkgs.nixlore.dev>
In-Reply-To: <14392@nixpkgs.nixlore.dev>
References: <14392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14392#issuecomment-204813402
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the user controls both the process and gdb, I think it's very reasonable to allow the user to attach gdb to a running process. I don't see how preventing that really buys you anything. Can you elaborate?

As for testing, you can build just the kernel via `nix-build -A linux*_latest`. You can run vm tests with `nix-build nixos/tests/test-name.nix`; this is just to establish that it will in fact run (I don't see why it wouldn't, but never hurts to be sure).
