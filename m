From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make cross-compiling with the crossSystem argument work (v2)
Date: Sat, 24 Dec 2016 20:08:42 +0000
Message-ID: <21388.c269098478@nixpkgs.nixlore.dev>
In-Reply-To: <21388@nixpkgs.nixlore.dev>
References: <21388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21388#issuecomment-269098478
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DavidEGrayson you pinged me mentioning conflicts with my https://github.com/NixOS/nixpkgs/pull/21268 . Well besides the files changed there is a difference in approach. Currently in nixpkgs, as we both know, there is a only a very sloppy attempt to make nativeDrvs and crossDrvs. You clean that up with `overrideNativeDrv`, whereas I throw it out altogether. So were I to rebase mine on yours, I'd need to revert using those two lib functions (there's not bad, just no longer have any use), and changes like `pythonSupportReally`, whereas if you revert on mine, your diff should just shrink dramatically with no need to revert any of my changes.
