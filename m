From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Sat, 24 Dec 2016 19:38:26 +0000
Message-ID: <21268.c269097645@nixpkgs.nixlore.dev>
In-Reply-To: <21268@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#issuecomment-269097645
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK this is ready to be reviewed!

I haven't tested cross-compiling as much---it ought to have a much better foundation than before, but not necessarily be less broken. I have however tested that linux hashes are unchanged and the travis script passes locally.

Once this is reviewed and merged, I'll do the big `crossSystem => hostSystem` `stdenv.cross => targetSystem` rename as a separate PR as it's very big and very boring. I'd like to simultaneously assist with rebasing @DavidEGrayson's work, and use that PR to actually ensure cross compiling works, and is tested so it won't break again.
