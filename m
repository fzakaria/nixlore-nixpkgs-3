From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: nixos-assimilate: Turn currently running system into NixOS
Date: Mon, 31 Mar 2014 09:51:19 +0000
Message-ID: <2079.c39071100@nixpkgs.nixlore.dev>
In-Reply-To: <2079@nixpkgs.nixlore.dev>
References: <2079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2079#issuecomment-39071100
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice :)
On Mar 31, 2014 12:28 AM, "aszlig" notifications@github.com wrote:

> This command would not only be very useful for users to switch to NixOS
> but also would get NixOps https://github.com/NixOS/nixops to support a
> large variety of different hosters. Also this would simplify the Hetzner
> bootstrapping process.
> 
> The implementation would look like this:
> - Gather hardware, networking and maybe partition information.
> - Evaluate configuration and build NixOS system.
> - Inject a initrd+kernel somewhere in the current system (maybe search
>   for a continuous region within the free disk space).
> - Overwrite boot loader with pointers to the injected initrd+kernel.
> - Sync
> - reboot -f
> - Erase disk and repartition (at least in the first implementation of
>   nixos-assimilate, because detecting available partitions and reusing
>   them could become quite difficult).
> - Create filesystems and mount.
> - Copy closures into the new filesystem layout.
> - pivot_root into the new system and bootup NixOS.
> 
> In order to properly (re)partition, we need to do the refactoring of
> nixpart https://github.com/aszlig/nixpart to first of all not be based
> on kickstart syntax and also have a sane way to specify filesystem layouts.
> 
> nixpart is based on blivet https://fedoraproject.org/wiki/Blivet, which
> works with partitioning information in a tree-like structure and also is
> able to detect existing filesystem layouts, so it's perfectly suited to
> work with Nix expressions.
> 
> That means we need to refactor nixpart to use Nix expressions to specify
> the filesystem layout and remove all kickstart-related stuff (kickstart is
> more than just a way to specify partitioning and has dependencies and
> complexity which we really don't need).
> 
> And of course, before we could do that, we need to come up with a sane
> layout for specifying partitions, possibly something that would blend in
> seamlessly with the fileSystems attribute set.
> 
> This possibly affects/fixes NixOS/nixops#168https://github.com/NixOS/nixops/issues/168and
> #1080 https://github.com/NixOS/nixpkgs/issues/1080.
> 
> ## 
> 
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/issues/2079
> .
