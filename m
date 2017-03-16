From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd.services.<foo>.path and buildInput hooks?
Date: Thu, 16 Mar 2017 19:13:29 +0000
Message-ID: <22498.c287162156@nixpkgs.nixlore.dev>
In-Reply-To: <22498@nixpkgs.nixlore.dev>
References: <22498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22498#issuecomment-287162156
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> a systemd service hould not run a in a "development environment", in my opinion.

Oh, I fully agree. I just want things to work reliably 😄 

> you don't need headers or pkgconfig files to run a c-based service, so you shouldn't run the build hooks for this stuff.

No but sometimes I need `(DY)LD_LIBRARY_PATH`. I get that in almost all cases that sort of thing should be handled by a wrapper, but I want to make sure that it's hard to screw up too.

> But I don't think that a runtime-environment should be the same as a development/build-environment.

100% agree 😄 

My point in this ticket is just that there are some things you might want in both contexts, both at runtime and at development/build time. Definitely not proposing bringing in all sorts of annoying build-time dependencies in at runtime; I just don't think we maintain enough information to do this sensibly right now.
