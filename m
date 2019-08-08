From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add GNOME3 ISO, Don't run graphical installer ISOs as root
Date: Thu, 08 Aug 2019 11:53:59 +0000
Message-ID: <66313.c519486789@nixpkgs.nixlore.dev>
In-Reply-To: <66313@nixpkgs.nixlore.dev>
References: <66313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66313#issuecomment-519486789
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @edolstra 
> I'm not too keen on providing multiple graphical ISOs. Apart from the overhead this adds to the release process (in terms of storage costs and upload time), I'd rather have one well-tested ISO than multiple poorly tested ones. It also adds friction for new users since they have to decide which ISO to download, and it's not obvious which one is better.

Are we saying that manually testing these is the way to go?
Because if we had good automated tested for these it shouldn't be  a problem how many ISO's we distribute, aside from the technical overhead. Additionally, I've put a lot of work into GNOME3 in NixOS, I'd like my work to be visible to users trying it.  It's a good way to attract desktop users in general.

Additionally, any graphical ISO would be better for new users. And I'm not sure we'd be able to deduce one as being "better" plainly but better for a particular person's preference. I'd say it's simply another option of graphical ISO so I don't think it would cause to much trouble in the decision process.

> @lheckemann 
> One concern I have is that this would add another big file to the release

Indeed it is a big file, but it's still smaller than other GNOME3 based iso's in the wild.

Examples
* [Ubuntu 19.04](https://ubuntu.com/download/desktop/thank-you/?version=19.04&architecture=amd64) (2.1 GB)
* [Fedora Workstation 30](https://getfedora.org/en/workstation/download/) (1.9)
* [Manjaro](https://osdn.net/dl/manjaro/manjaro-gnome-18.0.4-stable-x86_64.iso) (2.0 GB)
* [Pop!_OS]( https://pop-iso.sfo2.cdn.digitaloceanspaces.com/19.04/amd64/intel/10/pop-os_19.04_amd64_intel_10.iso) (2.1 GB)

Though [Opensuse Leap](https://software.opensuse.org/distributions/leap) has somehow got it to 921 MB.

So I'd say, comparatively, it's in line with being one of the smaller ones.

> @edolstra 
> We could merge this without the changes to nixos/release.nix for now.

I can see how we wouldn't want to block this on that, I respect your guidance if you think the technical overhead should cause us to consider carefully adding this to the release.
