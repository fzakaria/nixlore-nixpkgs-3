From: "OJFord" <OJFord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keybase file system (KBFS) not working?
Date: Thu, 02 Feb 2017 20:18:18 +0000
Message-ID: <22375.c277071034@nixpkgs.nixlore.dev>
In-Reply-To: <22375@nixpkgs.nixlore.dev>
References: <22375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22375#issuecomment-277071034
X-GitHub-Login: OJFord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin I see, thank you. I'm just running on a personal machine as the sole user (well, sole non-root and with login) so that doesn't affect me, but it makes sense.

There is [a kbfs package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/security/kbfs/default.nix) as yorickvP mentioned, but when run it complains about not being able to talk to the Keybase server - possibly because it's out of date as suggested, I didn't dig deeper.

Ought that to work, if up to date? I'm afraid I'm not aware of the module v package distinction - is the former such that it would be `filesystems.kbfs.enable = true;` for example, rather than adding to a list of packages?

I don't think it matters that it's at a global location in a multi-user system, since Keybase will require that the user's logged in for access to `/keybase/private/username` and any `/keybase/private/username,sharedwith1,...` directories.
