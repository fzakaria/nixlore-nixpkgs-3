From: "klao" <klao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libc: set the 'zonedir' from tzdata package
Date: Fri, 02 May 2014 03:54:53 +0000
Message-ID: <2447.c41984500@nixpkgs.nixlore.dev>
In-Reply-To: <2447@nixpkgs.nixlore.dev>
References: <2447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2447#issuecomment-41984500
X-GitHub-Login: klao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, to this:

> So I propose setting it to /nix/var/zoneinfo which would also work outside nixos.

(Here I read 'it' as the libc's compiled-in `zonedir` path.)

There are two issues with this:
1. Are there any mechanisms to populate `/nix/var/random_stuff` outside NixOS? (Maybe there is, I don't know much about it...)
2. This is still very much unlike Nix handles library dependencies:
- You cannot compile two versions of the same program that use two different `tzdata`. (Well, you can work-around it by creating a wrapper that sets `TZDIR`, but this is different from the normal Nix mechanism for this.)
- This is just dirty codification of an implicit dependency. "We know that we depend here on something, but we won't tell you on what exactly." And I like the uncompromising purity in Nix, and I think it would be nice to keep it here too!
