From: "mbrgm" <mbrgm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [nixos] Cannot set password after turning off users.mutableUsers
Date: Mon, 08 Sep 2014 17:09:24 +0000
Message-ID: <3788.c54853089@nixpkgs.nixlore.dev>
In-Reply-To: <3788@nixpkgs.nixlore.dev>
References: <3788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3788#issuecomment-54853089
X-GitHub-Login: mbrgm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rickynils I tried setting `users.extraUsers.root.passwordFile`, but without any effect. I guess this happens because `users.extraUsers.root.password == ""` (by default --> see https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/users-groups.nix#L424) overrides the `passwordFile` option.

However, I cannot set `security.initialRootPassword` to null. This makes it impossible to keep the root password out of the configuration while `users.mutableUsers == false`.
