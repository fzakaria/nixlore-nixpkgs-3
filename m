From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildEnv silently ignore the mime files of packages
Date: Mon, 22 Feb 2016 01:44:52 +0000
Message-ID: <13134.c186967041@nixpkgs.nixlore.dev>
In-Reply-To: <13134@nixpkgs.nixlore.dev>
References: <13134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13134#issuecomment-186967041
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use `systemPackages` or add the `postBuild` to your buildEnv.

This only happend when you use buildEnv manually (as described in the mutiple packages wiki), for `systemPackages` (the prefer way IMO) the hooks does exist in system-path.nix.

Hardcode the hooks in buildEnv is not a good idea because a profile can install many buildEnv , if we build the cache for every buildEnv, then collision occur.
