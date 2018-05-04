From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic-rest-server module: init
Date: Fri, 04 May 2018 19:21:56 +0000
Message-ID: <39943.c386706637@nixpkgs.nixlore.dev>
In-Reply-To: <39943@nixpkgs.nixlore.dev>
References: <39943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39943#issuecomment-386706637
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda I tought about adding an option to set the `.htaccess` file but decided against it for several reasons.

1. I don't like to modify files in `dataDir` from nix and it seems rest-server currently doesn't allow to specify an alternative location.
2. The user password (even with bcrypt) should probably not got into the nix store anyway.

Also they seem to have changed some things regarding authentication after 0.9.7 (like the `--no-auth` flag) so I might revisit this after the next version is released.

I also think a test might be good but as you said this can be done in a next PR.
