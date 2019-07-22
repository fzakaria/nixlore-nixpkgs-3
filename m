From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: allow configuration of net frontend and backend
Date: Mon, 22 Jul 2019 09:32:37 +0000
Message-ID: <65212.c513716745@nixpkgs.nixlore.dev>
In-Reply-To: <65212@nixpkgs.nixlore.dev>
References: <65212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65212#issuecomment-513716745
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thefloweringash I see, `-net nic` automatically creates a hub and that's why it only issues a warning when no backend is specified. I assumed the same behavior happens with new options but it turns out they require a backend.

I also misunderstood how tests work - `Machine.pm` default arguments aren't usually used, instead NixOS testing harness passes a script built by `qemu-vm.nix` which has its own set of qemu arguments. That's why other random tests that I tried succeeded - I needed to explicitly test ones that use `createMachine`.
