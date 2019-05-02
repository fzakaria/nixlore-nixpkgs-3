From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UIDs are not assigned for all service module users
Date: Thu, 02 May 2019 20:57:42 +0000
Message-ID: <60732.c488829636@nixpkgs.nixlore.dev>
In-Reply-To: <60732@nixpkgs.nixlore.dev>
References: <60732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60732#issuecomment-488829636
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some time now I've started telling people to stop giving static uid's to users, because it's not needed anymore. NixOS can choose uid's on its own, while reusing previously deleted users uid's since https://github.com/NixOS/nixpkgs/commit/a57bcd38b49. There are only very few cases where it makes sense for a service to have a static uid, such as in multi-machine services that need matching uid's on their files or whatever.

If you look at the file that assigns static uid, you'll notice this comment here: https://github.com/NixOS/nixpkgs/blob/bd941433d052f336ccde6b20c8a722abda3fb78f/nixos/modules/misc/ids.nix#L340-L343

This means, we have about 85 uid's left in that range! Over the past years, people have been adding static uid's in this file, almost completely filling up our reserved range from 0-400, see https://github.com/NixOS/nixpkgs/blob/bd941433d052f336ccde6b20c8a722abda3fb78f/nixos/modules/programs/shadow.nix#L13-L16

Yes, we might be able to extend the ranges, but that's ugly and only temporarily solves the problem.

I think there's two things we could do improve this situation:
- Make the user/group modification script error out when there's a conflict.
- Reserve different ranges of uid's for `uid = null` and `uid = <number>` in non-nixpkgs code. So perhaps uid's in the range 1000-20000 could be used by `uid = <number>`, so the user is free to choose any of those without fear of conflict, because `uid = null` will only give out uid's above 20000.
