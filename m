From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grip-0.8: indexed grip
Date: Fri, 15 Nov 2019 20:57:12 +0000
Message-ID: <60182.c554525318@nixpkgs.nixlore.dev>
In-Reply-To: <60182@nixpkgs.nixlore.dev>
References: <60182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60182#issuecomment-554525318
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I tested that crosscompilation when I first created this merge request.
This must be dependency created by #73195 . Fun thing is that I modified grip on master to remove dependency on multithreading and other C++11 things that the #73195 enabled in Nix when crosscompiling. Guess you need to install that missing library into system, it is not dll created by grip.
