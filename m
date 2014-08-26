From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [nixos] Cannot set password after turning off users.mutableUsers
Date: Tue, 26 Aug 2014 12:20:37 +0000
Message-ID: <3788.c53412038@nixpkgs.nixlore.dev>
In-Reply-To: <3788@nixpkgs.nixlore.dev>
References: <3788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3788#issuecomment-53412038
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti if the password is not in configuration.nix, leave the one in /etc/shadow. /etc/shadow is rw-r----- for a reason, and it's the reason why I have mutableUsers = true because I don't want hashed passwords to go readable in the nix store.
The /etc/shadow is modified during the activation, it shouldn't be hard to decide not to update it if no option has ever been specified in configuration.nix.
