From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] arrow-cpp: add pkgsStatic support
Date: Mon, 16 Dec 2019 23:08:38 +0000
Message-ID: <75798.r332925524@nixpkgs.nixlore.dev>
In-Reply-To: <75798@nixpkgs.nixlore.dev>
References: <75798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75798#pullrequestreview-332925524
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great stuff!

Overall requests:

* For packages that allow configuring the building of static and shared libs separately (thus, also allow building both of them), can we used the argument names `enableStatic ? false` and `enableShared ? true` instead of a single `static ? false` argument?
  That makes it a lot more obvious to figure out what exactly the option does. So far in nixpkgs, the semantics of just `static` is quite inconsistent: For some packages it _additionally_ enables static libs, for some others it turns off shared libs and builds only static, and for a few (like `zlib`) it puts static libs into a separate `.static` output.
* For the few packages that (usually for not-so-great reasons / bad upstream packaging reasons) allow only static XOR shared libs, could you point that out with a comment?

Thanks!
