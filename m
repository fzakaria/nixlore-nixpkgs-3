From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_mount: do not re-prompt for password
Date: Tue, 26 Oct 2021 08:29:30 +0000
Message-ID: <49896.c951706994@nixpkgs.nixlore.dev>
In-Reply-To: <49896@nixpkgs.nixlore.dev>
References: <49896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49896#issuecomment-951706994
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samueldr , the only case that "breaks" (and the reason for quotes is the fact that it really isn't) with this change is the following:

1. a generation is created without any encrypted homes for user xxx
2. user xxx logs in and adds encrypted home config to `configuration.nix`
3. user xxx runs `nixos-rebuild switch` (or test)
4. encrypted home for xxx is not decrypted and mounted

*But*, having your `$HOME` get remounted underneath you seems like a really bad idea anyway.

So while there is a change in how things work for one very special case, in general this makes things *much* nicer when using encrypted homes.

Any strong objections? If not, let's get this shipped.
