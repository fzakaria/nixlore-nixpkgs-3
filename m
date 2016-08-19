From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Infinality: update fontconfig-ultimate, add cairo patches
Date: Fri, 19 Aug 2016 21:30:16 +0000
Message-ID: <17846.c241140392@nixpkgs.nixlore.dev>
In-Reply-To: <17846@nixpkgs.nixlore.dev>
References: <17846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17846#issuecomment-241140392
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should leave Infinality support enabled by default for the upcoming 16.09 release given that we would most likely have freetype 2.6.5 there for which there are updated patches (see https://github.com/NixOS/nixpkgs/pull/17770#issuecomment-240982060).

We also may want to add extra flags to other software to disable those patches (they are independent of each other, i.e. Cairo patches can be used without patching freetype) or say allow option 2 if wanted. I'm lazy to do that myself but PRs would be gladly accepted.

For the future freetype update if Infinality's author won't pick it up again we may move to option 2 by default.

> I have an issue with applying the very large Infinality patches from fontconfig-ultimate to FreeType (not the cairo ones) even when fonts.fontconfig.ultimate.enable is set to false. 

I'm not sure I understood you correctly there -- why `fonts.fontconfig.ultimate.enable`would solve the problem with applying patches?
