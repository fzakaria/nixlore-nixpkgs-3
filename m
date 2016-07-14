From: "phunehehe" <phunehehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: repackage in an FHS environment
Date: Thu, 14 Jul 2016 07:26:58 +0000
Message-ID: <16752.c232584371@nixpkgs.nixlore.dev>
In-Reply-To: <16752@nixpkgs.nixlore.dev>
References: <16752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16752#issuecomment-232584371
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor I don't know enough about fonts to jump in that rabbit hole sorry :)
The latest update has been tested from a clean state through installing components of the SDK and building an existing project.
- An explicit `LD_LIBRARY_PATH` is used as stated above but I'm happy to put those into `targetPkgs` if that's desirable.
- Same for the removal of `idea.android-studio`, though IMO it should be removed if it's unusable.
- If at some point we can make it work with OpenJDK, having `android-studio` and `android-studio-nonfree` would make sense. I'd probably use the non-free version because it's recommended upstream, but I can understand having a choice is good.
