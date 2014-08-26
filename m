From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [nixos] Cannot set password after turning off users.mutableUsers
Date: Tue, 26 Aug 2014 11:12:04 +0000
Message-ID: <3788.c53405108@nixpkgs.nixlore.dev>
In-Reply-To: <3788@nixpkgs.nixlore.dev>
References: <3788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3788#issuecomment-53405108
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reopening. I think the hashed password should not go in the readable nix store if the administrator does not want to. With mutableUsers = false, isn't it possible to just keep the existing shadow password as long as no option in nixos is given to specify the password?
That is, no nixos options -> do not replace the old password in shadow.
