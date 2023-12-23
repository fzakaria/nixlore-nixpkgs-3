From: "WillPower3309" <WillPower3309@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adopt "clear linux" patches?
Date: Sat, 23 Dec 2023 08:07:00 +0000
Message-ID: <63708.c1868237132@nixpkgs.nixlore.dev>
In-Reply-To: <63708@nixpkgs.nixlore.dev>
References: <63708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63708#issuecomment-1868237132
X-GitHub-Login: WillPower3309
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > There is a lack of documentation on how to add build flags to most packages (including the kernel). Without this, other users will not be able to experiment with the build.
> 
> I dont understand. Why not add complete packages with the new binaries? 
> 

Because nix is a source based Linux package manager. Build flags are added as default values in a package definition that can be optionally overriden by a user, so making a new package definition for a build flag that can be optional is an antipattern.
