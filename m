From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [nixos] Cannot set password after turning off users.mutableUsers
Date: Tue, 26 Aug 2014 14:22:34 +0000
Message-ID: <3788.c53427628@nixpkgs.nixlore.dev>
In-Reply-To: <3788@nixpkgs.nixlore.dev>
References: <3788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3788#issuecomment-53427628
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 26/08/2014 16:14, Alexey Muranov wrote:

> I am wondering by the way: if a password has been (compromised and)
> changed, with immutable users enabled, wouldn't currently (14.04)
> anyone still be able to log in with the old password using an older
> generation?
> 
> No. /etc/shadow is not a symlink to anything in the store. It's being
> modified by the activation script.
