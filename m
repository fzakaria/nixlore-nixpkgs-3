From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rebuilding virtualbox while a virtual machine is running results into a freeze (of the host)
Date: Fri, 19 Dec 2014 14:55:09 +0000
Message-ID: <5391.c67647572@nixpkgs.nixlore.dev>
In-Reply-To: <5391@nixpkgs.nixlore.dev>
References: <5391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5391#issuecomment-67647572
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we assume that no kernel modules get automatically reloaded, the culprit
might be here:
https://github.com/NixOS/nixpkgs/blob/f7384b8c75a17689aca3a53617b937e1bf67b417/nixos/modules/programs/virtualbox-host.nix#L89-L111
in the vboxnet setup?

On Fri Dec 19 2014 at 3:47:31 PM Domen Kožar notifications@github.com
wrote:

> Message-wise it happens during systemd unit restart (that's activation
> scripts, right?)
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/5391#issuecomment-67646567.
