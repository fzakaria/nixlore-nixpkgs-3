From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd's PermissionsStartOnly is deprecated
Date: Wed, 20 Mar 2019 00:41:41 +0000
Message-ID: <53852.c474638894@nixpkgs.nixlore.dev>
In-Reply-To: <53852@nixpkgs.nixlore.dev>
References: <53852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53852#issuecomment-474638894
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From #56265

> Dropping the link to an old comment here here, in case it gets lost again during rebases:
>
> https://github.com/NixOS/nixpkgs/pull/56265#discussion_r264064056
>
> TLDR:
> tmpfiles is a very unlucky name - these directories are really not temporary, and could be used if `StateDirectory`, `RuntimeDirectory` and `ConfigurationDirectory` aren't enough, (or more complex directory layouts inside need to be created or shared across multiple units)

We should use `StateDirectory`, `RuntimeDirectory` and `ConfigurationDirectory` where possible, but sometimes it's not enough (when files are shared between multiple units, symlinks needed to be set up, custom permissions etc.
