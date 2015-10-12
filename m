From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leksah: add the appropriate deps (don't merge)
Date: Mon, 12 Oct 2015 14:23:00 +0000
Message-ID: <10351.c147412153@nixpkgs.nixlore.dev>
In-Reply-To: <10351@nixpkgs.nixlore.dev>
References: <10351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10351#issuecomment-147412153
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agree that we should identify why it's called twice.

Should I move these lines up to wrapProgram? They must exist somewhere in the code base already as pithos is wrapped twice, once by wrapGAppsHook and once by the python stuff and that somehow just works:

```
$ ls -la /nix/store/*-pithos-*/bin
-r-xr-xr-x 1 root nixbld 1.8K Jan  1  1970 pithos*
-r-xr-xr-x 1 root nixbld 2.8K Jan  1  1970 .pithos-wrapped*
-r-xr-xr-x 1 root nixbld  389 Jan  1  1970 ..pithos-wrapped-wrapped*
```
