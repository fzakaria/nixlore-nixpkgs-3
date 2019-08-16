From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: add isELFExec, isELFDyn, fix wrappers
Date: Fri, 16 Aug 2019 20:36:55 +0000
Message-ID: <66725.c522143520@nixpkgs.nixlore.dev>
In-Reply-To: <66725@nixpkgs.nixlore.dev>
References: <66725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66725#issuecomment-522143520
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking for specific ELF types seemed very generic and useful outside of qt world too, like for the `wrapGAppsHook`, which is why I added it to stdenv setup.sh.

`wrapGAppsHook` currently seems to only check on the executable bit, so might run into similar issues if permission bits are a bit odd. I didn't check whether derivations set `dontWrapGApps` because of that - but this should probably be done in a follow-up PR, if we agree with this one.
