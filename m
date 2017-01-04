From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSUserEnv chroot, openjdk, statically-linked libraries in .so's, clang, and the procedure linkage table
Date: Wed, 04 Jan 2017 12:36:46 +0000
Message-ID: <21606.c270361313@nixpkgs.nixlore.dev>
In-Reply-To: <21606@nixpkgs.nixlore.dev>
References: <21606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21606#issuecomment-270361313
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on what do you perceive as a problem. I think the best course of action is to granularize our dynamic linking so that not the whole Java links to e.g. fontconfig or GTK but only the library that actually uses it. This will be a bit tedious but that's what Java library authors seem to expect. 

The root of the problem, if the theory is correct, needs design fixes for ld.so so that statically linked symbols can't be overridden like this. This is a bit more difficult to explore, implement and upstream ~_^. 
-- 
Nikolay.
