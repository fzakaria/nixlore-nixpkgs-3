From: "Phreedom" <Phreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Azure image
Date: Wed, 09 Dec 2015 05:58:10 +0000
Message-ID: <3986.c163119529@nixpkgs.nixlore.dev>
In-Reply-To: <3986@nixpkgs.nixlore.dev>
References: <3986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3986#issuecomment-163119529
X-GitHub-Login: Phreedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thursday, November 26, 2015 21:59:31 lizzha wrote:

> Hi all, I'm from the team that owns the WALinuxAgent, we would like to
> enable the agent to support NixOS and enable NixOS running in Azure. I was
> learning NixOS but not much familiar yet, so it's great to see the
> discussion here. Would anyone be willing to help and work with us to come
> out a solution?
> 
> ---
> 
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/issues/3986#issuecomment-160049522

I have patched WALinuxAgent and added support for it in NixOS azure image. See 
6db67186f2ea8dd6cd5fb3a048dd9facd749c81a and 
c16f90f515856bad037e579f131a5ea61ce6699f

The image can now be correctly provisioned by azure-cli and its status ends up being 
"provisioned" instead of "provisioning timed out".

Feedback and testing are welcome. This is a sample script to build the image: 
https://github.com/NixOS/nixpkgs/blob/master/nixos/maintainers/scripts/azure/create-azure.sh

Unfortunately, at this moment you are likely to encounter bugs 
https://bugs.launchpad.net/qemu/+bug/1490611 and https://github.com/Azure/azure-xplat-cli/issues/2168

To work around them, you may have to revert qemu to 2.2.0, and in azure-image.nix add 
"-o subformat=fixed" option to "${pkgs.vmTools.qemu}/bin/qemu-img convert -f raw -O 
vpc $diskImage $out/disk.vhd".
