From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No documentation for `placeholder` requiring nix v2
Date: Mon, 26 Mar 2018 16:20:55 +0000
Message-ID: <37875.c376224953@nixpkgs.nixlore.dev>
In-Reply-To: <37875@nixpkgs.nixlore.dev>
References: <37875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37875#issuecomment-376224953
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, this worked on one of my machines:

```
$ nix-channel --rollback
$ nix-env -i nix
```

Another one hasn't been updated in too long, so even nix-unstable is an old 1.12pre that doesn't have  placeholder.  For that machine, I went into my nixpkgs checkout and checked out revision `cc4677c36ee` (from my other machine, since it should have decent hydra caches) and used that to bootstrap a useful nix.

That was a fun 20 minutes that I shouldn't have had to spend.
