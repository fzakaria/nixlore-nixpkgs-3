From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinyxml: darwin compatibility
Date: Tue, 12 Apr 2016 22:26:19 +0000
Message-ID: <14375.c209128173@nixpkgs.nixlore.dev>
In-Reply-To: <14375@nixpkgs.nixlore.dev>
References: <14375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14375#issuecomment-209128173
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error you spotted earlier was serious since my patch had inadvertently switched linux builds to using `ld` to link rather than `g++`, leading to a missing C++ stdlib. I have picked up the bad habit of mostly ignoring travis builds since they almost always fail due to timeouts if nothing else.

I just have a tiny laptop I do my builds on, and it's pretty much always building nix things already since I've been submitting these patches :)

I don't know what to do to offload the build burden if hydra isn't enough. Would it make sense to have a separate `darwin-patches` branch that gets treated differently by hydra?
