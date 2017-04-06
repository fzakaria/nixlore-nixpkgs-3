From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 17.03: infinite recursion with dynamic mount points.
Date: Thu, 06 Apr 2017 13:26:58 +0000
Message-ID: <24570.c292173994@nixpkgs.nixlore.dev>
In-Reply-To: <24570@nixpkgs.nixlore.dev>
References: <24570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24570#issuecomment-292173994
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct; in fact, simply removing the `users.extraUsers.rpc` clause added in that commit is enough to build.

But it sounds like, while that may be the first commit that broke this, the true bug may be something pulling in rpcbind when it shouldn't.  I'll dig deeper if I have some free time.
