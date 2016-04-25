From: "benwbooth" <benwbooth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sssd: init at 1.13.3
Date: Mon, 25 Apr 2016 23:05:02 +0000
Message-ID: <14697.c214557532@nixpkgs.nixlore.dev>
In-Reply-To: <14697@nixpkgs.nixlore.dev>
References: <14697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14697#issuecomment-214557532
X-GitHub-Login: benwbooth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the texLive import and fixed a parallel build issue with jade.

I also removed the glibc commit since it's currently broken. I'm not sure how to proceed since changing something as fundamental as glibc needs more guidance and supervision. It might make more sense to submit the glibc changes as a separate PR.

Would it be possible to get sssd merged without the glibc changes? It wouldn't work properly until a solution to the glibc problem is found, but at least people could make use of use it with some hacks, e.g. manually copying the .so files into the glibc/lib folder.
