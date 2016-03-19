From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set a default value for MAIL in environment.variables
Date: Sat, 19 Mar 2016 18:00:07 +0000
Message-ID: <14051.c198759457@nixpkgs.nixlore.dev>
In-Reply-To: <14051@nixpkgs.nixlore.dev>
References: <14051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14051#issuecomment-198759457
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I checked the [derivation of `mutt`](https://github.com/neilmayhew/nixpkgs/blob/master/pkgs/applications/networking/mailreaders/mutt/default.nix) and it specifically overrides the mail spool location to be `~/mailbox` (using `--with-homespool=mailbox`). To me, this makes sense for _nixpkgs_, where we can't assume much about the rest of the system (eg we could be on Windows). It's better to set it just for _NixOS_ where we do have control over the global environment, and can make sure that MTA packages use the desired location (eg via [Postfix's symlink](https://github.com/NixOS/nixpkgs/commit/42c65fd1c9d07aa92ad9a5807c2332cdd9db7d95)).
