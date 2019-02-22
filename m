From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Programs using gdk_pixbuf 2.38 crash with 2.36 loaders from system
Date: Fri, 22 Feb 2019 21:05:00 +0000
Message-ID: <54278.c466547401@nixpkgs.nixlore.dev>
In-Reply-To: <54278@nixpkgs.nixlore.dev>
References: <54278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54278#issuecomment-466547401
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, so that's why I get a segfault in when trying to run UMLet (`nixpkgs.umlet`) from nixpkgs `master` on NixOS 18.09?

I can confirm that (like in #56145 & #55048) this happens also on b9d77e9, but not on `b9d77e9^` (f6c9a6729e6b57cb00c3781ddb83f3a1fc4c6ba5). (As the segfault looked so similar, I didn't `git bisect` and only tested these two revisions.)
