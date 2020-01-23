From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] execline: wrap unconditionally; strip
Date: Thu, 23 Jan 2020 18:26:10 +0000
Message-ID: <78372.c577810494@nixpkgs.nixlore.dev>
In-Reply-To: <78372@nixpkgs.nixlore.dev>
References: <78372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78372#issuecomment-577810494
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think there's any situation in which an unwrapped execlineb is
> useful

I think there is, if you don’t want to have an overhead of two `exec` calls per call to execlineb (which is about 2–10ms).

We don’t have to remove the wrapper, we can use `mkDerivation` instead of `runCommandCC`. I wasn’t aware that without the stdenv strip gcc was in the runtime closure, that’s a good catch.
