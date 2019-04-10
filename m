From: "Enteee" <Enteee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change virtualization-options for nixos-rebuild build-vm
Date: Wed, 10 Apr 2019 07:32:54 +0000
Message-ID: <59219.c481571469@nixpkgs.nixlore.dev>
In-Reply-To: <59219@nixpkgs.nixlore.dev>
References: <59219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59219#issuecomment-481571469
X-GitHub-Login: Enteee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My current work-around for this issue is defining a system environment variable `QEMU_OPTS`.
```
environment.variables = {
    QEMU_OPTS = "-m 4096 -smp 4 -enable-kvm";
};
```
Nevertheless I would still like to use the `virtualization.*` options.
