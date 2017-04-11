From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add aggregate job for a forthcoming nixpkgs-darwin-unstable channel
Date: Tue, 11 Apr 2017 14:44:45 +0000
Message-ID: <24799.c293286225@nixpkgs.nixlore.dev>
In-Reply-To: <24799@nixpkgs.nixlore.dev>
References: <24799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24799#issuecomment-293286225
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> a) it encourages for user A not to care about user B, resulting into the culture of "it works for me on Linux"

Except it's questionable whether user A *should* care about user B, or even if it's possible to. "it works for me on Linux" is inevitable given our current technologies, and I don't even think it would be right for us to encourage our developers in general to think otherwise right now

> c) you can pin nixpkgs to a specific commit now already and I encourage anyone to do it

Yes, but you can't get automatic catch-up and testing unless you run your own hydra

> d) you would essentially adding more and more packages to block the darwin channel, but you will never be able to please everyone except for requiring all darwin packages to pass

I don't think this is true. After all, we don't have all linux packages blocking the unstable channel. And darwin users are by and large very reasonable and understanding that darwin support is by necessity a second-class citizen.

> can we define a minimal set of packages that are required to work

I think so. The number of darwin users is small enough and reasonable enough that we can mostly just follow user requests. We don't have to solve the problem once and for all up front.

> can we make sure if a change breaks, we track who/what broke it can act in timely matter

Realistically this is up to the ##nix-darwin community to manage, at least until it's easy for linux devs to test things out on darwin.
