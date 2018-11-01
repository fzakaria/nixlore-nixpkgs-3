From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Description of localSystem is not helpful
Date: Thu, 01 Nov 2018 09:16:41 +0000
Message-ID: <49510.c434980412@nixpkgs.nixlore.dev>
In-Reply-To: <49510@nixpkgs.nixlore.dev>
References: <49510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49510#issuecomment-434980412
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be an error to not specify it given the above logic. That error could show some common use cases. 

I still don't know what the option actually means. 

`Specifies the platform on which NixOS should be built.`

I have read similar descriptions in GNU tools and those target system, etc., could be understood with some effort. This is not something you can give to someone and expect them to understand it.

It's not clear to me what the set of valid values is for example (I already looked at the source to get some sort of idea), but if I want to deploy nix to a Linux machine from a Mac system, I don't see what I should specify (nor do I see why I should specify something, because I already specified `localSystem`), but perhaps I missed in in one place (which brings us to the issue of defaults). 

In fact, I would suggest to just link to GNU documentation or alternatively write something so clear that nobody can ask a question about it.

I might not even export the symbol in the first place, because determining the arch can be done at deploy time too given an AMI, as in my case.
