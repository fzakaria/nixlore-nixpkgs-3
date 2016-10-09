From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] amazon ec2 and ami fixes
Date: Sun, 09 Oct 2016 21:33:14 +0000
Message-ID: <19031.c252514170@nixpkgs.nixlore.dev>
In-Reply-To: <19031@nixpkgs.nixlore.dev>
References: <19031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19031#issuecomment-252514170
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing this:
```
unpacking the NixOS/Nixpkgs sources...
attempting to fetch configuration from EC2 user data...
created 1 symlinks in user environment
ln: failed to create symbolic link '/root/.nix-defexpr/channels/channels': Read-only file system
```
I used this userdata:
``` nix
### https://github.com/grahamc/nixpkgs/archive/ec2-fixes.tar.gz nixos

{pkgs, ... }: {
  imports = [ <nixpkgs/nixos/modules/virtualisation/amazon-image.nix> ];
  ec2.hvm = true;
  security.sudo.wheelNeedsPassword = false;
  environment.systemPackages = [ pkgs.gitFull ];
  users.extraUsers.graham =
    { createHome      = true;
      home            = "/home/graham";
      description     = "graham";
      extraGroups     = [ "wheel" ];
      useDefaultShell = true;
      initialPassword = "foobar";
    };
}
```
however it doesn't sucessfully use the user-data for configuration. Any ideas on what is going on?

I made some other commits though on top of yours: https://github.com/grahamc/nixpkgs/commits/ec2-fixes
