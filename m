From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: init at 1.14.2
Date: Fri, 30 Dec 2016 12:08:51 +0000
Message-ID: <21150.c269764695@nixpkgs.nixlore.dev>
In-Reply-To: <21150@nixpkgs.nixlore.dev>
References: <21150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21150#issuecomment-269764695
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@e-user You can build on the top of [latest unstable channel](https://github.com/NixOS/nixpkgs-channels), this should decrease the build times drastically. Testing it on unstable channel is good enough, I believe.

I feel confident to write C but not confident enough to write complex and secure C (given that `nscd` runs as root and is used to authenticate users!). However it depends on how complex the code to add this to nscd would be. I imagine that if it's written nicely a simple addition of `case`s/`if`s with duplicated code from other tested paths would suffice, but my previous encounter with code in glibc (namely ld.so) wasn't so nice D:
