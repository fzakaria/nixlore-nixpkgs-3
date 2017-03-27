From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch --rollback scrambled ownership of home directories
Date: Mon, 27 Mar 2017 18:28:18 +0000
Message-ID: <24010.c289542158@nixpkgs.nixlore.dev>
In-Reply-To: <24010@nixpkgs.nixlore.dev>
References: <24010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24010#issuecomment-289542158
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this sounds like just a design flaw within mutableUsers

the initial switch deleted all users, because the original pre-nixops configuration.nix said they didnt belong

and because no uid has been specified, the rollback re-made them, and assigned the uid's on a first come, first serve basis (and not the same as before)

i have had similar problems when i force one user to uid 1000, then dont set a uid on the next, which allocates itself to 1000, and now they collide

my own solution has been to just always specify a uid on every user, so nixos cant collide or change its mind, and i dont have to deal with uid mapping at the nfs level either
