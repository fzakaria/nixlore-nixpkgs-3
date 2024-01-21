From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: warn if new release is out
Date: Sun, 21 Jan 2024 14:15:10 +0000
Message-ID: <20182.c1902642848@nixpkgs.nixlore.dev>
In-Reply-To: <20182@nixpkgs.nixlore.dev>
References: <20182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20182#issuecomment-1902642848
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat the problem is how to make users aware that they're using an old version.

`nixos-rebuild --upgrade` also won't upgrade users to new releases. The user has to find out that there even is a new release and then find the steps to upgrade to it all on their own.  
To us involved upstream, those two are trivial matters but that's not the case for every NixOS user, likely not even most of them at this point; certainly not when they're new to this. We should at the very least leave some breadcrumbs.

I think an eval warning that is pushed onto EOL channels which informs the user of the currently eval'd release's EOL status and how to upgrade would be an easy method to achieve this.  
It's hard to miss a big red warning IMHO.
