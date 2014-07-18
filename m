From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] consul: new package
Date: Fri, 18 Jul 2014 17:17:38 +0000
Message-ID: <2955.c49456509@nixpkgs.nixlore.dev>
In-Reply-To: <2955@nixpkgs.nixlore.dev>
References: <2955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2955#issuecomment-49456509
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor 

> What do you think about adding a comment at the top of the go2nix generated file stating that it is generated/DO NOT EDIT (or something), and possibly the full command line used to generate it?

That sounds look a good idea - I'll implement that soon.

> But that didn't work. The goDeps list in deps.nix is empty. How do you run it?

`go2nix` shells out to a really tiny go program that I wrote, which is probably where it's silently failing on you. I'll write up a `default.nix` that ties everything together, and when development settles, I think I'll also try to get `go2nix` in nixpkgs. I'm going to be tied up until later tonight, but I think I can get that done later and give you a heads up.
