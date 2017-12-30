From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitscope: init at 2017-12-28
Date: Sat, 30 Dec 2017 21:29:01 +0000
Message-ID: <33148.c354569322@nixpkgs.nixlore.dev>
In-Reply-To: <33148@nixpkgs.nixlore.dev>
References: <33148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33148#issuecomment-354569322
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vidbina: Yes, you are absolutely right about Nix. But no, these packages are not worthless to me.

The thing is that Nix only cares about the _build_ environment. I may have a different _runtime_ environment than you, based on what packages and services I have on my system. The build worked just fine, it was the runtime that broke.

As a quick test I did try to run one of the bitscope packages in a clean environment (env -i ...) but no success. I'll have bisect my config to find what causes the breakage.
