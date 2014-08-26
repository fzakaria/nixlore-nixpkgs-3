From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [nixos] Cannot set password after turning off users.mutableUsers
Date: Tue, 26 Aug 2014 14:05:56 +0000
Message-ID: <3788.c53424936@nixpkgs.nixlore.dev>
In-Reply-To: <3788@nixpkgs.nixlore.dev>
References: <3788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3788#issuecomment-53424936
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 26/08/2014 16:01, Eelco Dolstra wrote:

> The reimplementation of the user/group handling in 1a75958
> https://github.com/NixOS/nixpkgs/commit/1a75958be52f5c2f062ace0935c1a2d43c8f7f55
> (staging branch) makes it possible in principle to have mutable
> passwords with |mutableUsers = false|. It doesn't allow that at the
> moment, since it just overwrites all shadow password entries with the
> declared passwords. I didn't want to change behaviour that people
> might rely on.
> 
> We should probably have two options in the users type:
> |hashedPassword| (which would overwrite the shadow password) and
> |initialHashedPassword| (which would only be used if the account
> doesn't already exist).
> 
> If no password is specified is probably an user error in the current
> situation. With hashedPassword and initialHashedPassword we're still
> relying on the user to know he _has_ to specify a password in the nixos
> configuration.
> This is confusing and often leads to this kind of problems (happened to
> me again), when people is locked out of the system.
