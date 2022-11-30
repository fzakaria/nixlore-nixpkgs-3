From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change virtualization-options for nixos-rebuild build-vm
Date: Wed, 30 Nov 2022 14:59:18 +0000
Message-ID: <59219.c1332300600@nixpkgs.nixlore.dev>
In-Reply-To: <59219@nixpkgs.nixlore.dev>
References: <59219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59219#issuecomment-1332300600
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that this is a workaround and not a good final solution, but if you want to do it in pure evaluation mode, this should work instead
```
{ modulesPath, ...}:
{
  imports = [ (modulesPath + "/virtualisation/qemu-vm.nix") ];
  virtualisation.memorySize = "1G";
}
```
