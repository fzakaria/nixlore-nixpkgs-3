From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: We have a ton of Erlang interpreters and even more top-level attributes for them
Date: Sun, 19 Mar 2017 16:41:08 +0000
Message-ID: <24047.c287629255@nixpkgs.nixlore.dev>
In-Reply-To: <24047@nixpkgs.nixlore.dev>
References: <24047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24047#issuecomment-287629255
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the maintainer of the basho fork of Erlang, I can attest that Riak, Riak CS and Stanchion officially list that specific fork of the interpreter to function properly.
There is a massive shift between R17 and R18 that breaks and deprecates large portions of the os namespace functionality in terms of API naming and arity of functions. We should be hesitant when removing either of these.
I haven't personally seen a package need R15 or R14 specifically.

Maybe a general game plan for the time being would be to review all packages in 'top-level/all-packages.nix' and see which packages specifically need R14. If no packages require it, then we can safely remove it. We can do this for R15 as well, so on so forth.

I would be extremely hesitant when removing specific versions of the interpreter. The community created those packages for a reason, and we don't want to remove these packages unless that reason is null and void.
