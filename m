From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.xserver.resolutions does not apply in qemu VMs
Date: Fri, 18 Aug 2017 15:44:58 +0000
Message-ID: <18523.c323389189@nixpkgs.nixlore.dev>
In-Reply-To: <18523@nixpkgs.nixlore.dev>
References: <18523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18523#issuecomment-323389189
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For posterity:

`resolutions` is overrided at [nixos/modules/virtualisation/qemu-vm.nix line 512](https://github.com/NixOS/nixpkgs/blob/b6a746daa1677f3a56a72cea8bc97a9618a667bd/nixos/modules/virtualisation/qemu-vm.nix#L512).
`mkVMOverride` is `mkOverride 10`, so you can force the value you want with something like:
`services.xserver.resolutions = lib.mkOverride 9 { x = 1680; y = 1050; };`

This old issue can be closed.
