From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd's PermissionsStartOnly is deprecated
Date: Sun, 27 Dec 2020 14:24:11 +0000
Message-ID: <53852.c751473569@nixpkgs.nixlore.dev>
In-Reply-To: <53852@nixpkgs.nixlore.dev>
References: <53852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53852#issuecomment-751473569
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm trying to package a Django app, and need to make its `/static/` subdir (which is in `/var`, not in the nix store) world-readable recursively so that nginx can read it.
> 
> How do I do that with `systemd-tmpfiles`?

If the user specificed in the unit owns the files in `/static`, it should be able to just `chmod -R +x`. shouldn't it? You don't need to become root for this.
