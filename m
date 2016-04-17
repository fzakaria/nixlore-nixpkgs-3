From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reduce default value for "binary-caches-parallel-connections" from 150 to 40
Date: Sun, 17 Apr 2016 14:20:25 +0000
Message-ID: <9453.c211027817@nixpkgs.nixlore.dev>
In-Reply-To: <9453@nixpkgs.nixlore.dev>
References: <9453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9453#issuecomment-211027817
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `binary-caches-parallel-connections = 1` in my nix.conf (via remounting /nix/store rw), this same error still happens, which means that your "fix" is never going to work. I think this program is just flawed in so many ways; the only thing which will really crush this issue which has been annoying users since at least 2013 [1] (and likely before) is to rewrite this program in a more intelligent fashion. 

If the same computer is able to run a webbrowser to download the _very_same_ file, and your program cannot, your program is just broken. It is unresponsible to continue to distribute this program, IMHO. 

If the program notices that downloading for some reason is extremely slow or makes no progress, it should try a different method of getting those same bytes to do some root cause analysis as to what the issue might be. As long as the network is not broken (it could try to fetch some configurable list of URLs of major popular websites), this is a critical piece of infrastructure which should always work. 

Can you please explain why after at least three years you still have failed to implement a correct version of this program? Is it that you intentionally want to write broken software? Is it just that your skills are limited? By "you" I am talking about everyone who is responsible for a NixOS release.

I am just trying to figure out what the problem is, because _clearly_ there is a problem. 

[1] http://lists.science.uu.nl/pipermail/nix-dev/2013-August/011518.html
