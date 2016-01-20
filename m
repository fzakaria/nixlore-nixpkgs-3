From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: fix on darwin
Date: Wed, 20 Jan 2016 07:28:23 +0000
Message-ID: <11798.c173117491@nixpkgs.nixlore.dev>
In-Reply-To: <11798@nixpkgs.nixlore.dev>
References: <11798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11798#issuecomment-173117491
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, right, my assumption in https://github.com/NixOS/nixpkgs/pull/11798#issuecomment-165705219 was wrong &ndash; apparently it _is_ necessary to do some kind of save-restore dance. While in these cases it's not too bad due to only having a single external `exec` at the end, it will probably be too cumbersome as a general technique (at least with `bash`).

I assume you have tested this well on darwin? Linux doesn't evaluate ATM, but I'll have a look into it.

#### How bash's environment seems to work

If one makes a change to a variable that is exported, that change _is_ propagated to sub-processes. Even if one marks it `local`, commands called _within_ the function inherit that (new) value.
