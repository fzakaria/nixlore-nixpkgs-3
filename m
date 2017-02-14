From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darcs broken in master
Date: Tue, 14 Feb 2017 10:40:27 +0000
Message-ID: <22765.c279672252@nixpkgs.nixlore.dev>
In-Reply-To: <22765@nixpkgs.nixlore.dev>
References: <22765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22765#issuecomment-279672252
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What your announcement lacks is the preferred order of approaches to fixes. For complicated partially auto-generated expression sets that sounds like a good thing to specify explicitly.

Is the expected order of approaches «dontCheck, doJailbreak, if that fails add a previous version of a dependency»? Is the stuff supposed to go into `configuration-common.nix`? If I know for sure that I am changing a package that just did not load at all, is it OK to just commit the change that makes it work somehow or is it still better to do a PR?

Edited to add `dontCheck` before `doJailbreak`
