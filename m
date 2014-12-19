From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rebuilding virtualbox while a virtual machine is running results into a freeze (of the host)
Date: Fri, 19 Dec 2014 14:17:24 +0000
Message-ID: <5391.c67642679@nixpkgs.nixlore.dev>
In-Reply-To: <5391@nixpkgs.nixlore.dev>
References: <5391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5391#issuecomment-67642679
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The activation script could simply try to do it the DKMS way, which would
work if no VMs are running, right? If it fails it could say why and propose
to have the user activate at boot instead?

On Thu Dec 18 2014 at 11:10:11 PM aszlig notifications@github.com wrote:

> Ultimately switching configuration should result in an error if the module
> tree cannot be reliably replaced. However I'm not quite sure how this
> _should_ be handled correctly. We could handle it during the activation
> script but I think the best way would if something like udev figures out
> the dependencies of the modules and replace them as soon as they're no
> longer in use.
> 
> The DKMS way is to stop all vbox modules and only if that succeeds it
> rebuilds the new modules and loads them again.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/5391#issuecomment-67565947.
