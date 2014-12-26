From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodePackages: recursive dependencies are broken again
Date: Fri, 26 Dec 2014 00:28:17 +0000
Message-ID: <5205.c68116447@nixpkgs.nixlore.dev>
In-Reply-To: <5205@nixpkgs.nixlore.dev>
References: <5205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5205#issuecomment-68116447
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, i've fixed this: https://github.com/NixOS/nixpkgs/commit/86744fef91ab55030c60f1fea68eaedf59773930, i'm closing this issue. Recursive dependencies now work. All packages, except 2 build, webdrvr don't build, becuase webdrvr can't download selenium, and karma, because currently we can't handle optional dependencies(fsevents), but those two packages didn't build before too. I will fix these two another day.
