From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: document design behind `/run/opengl-driver`
Date: Fri, 10 Nov 2017 20:35:07 +0000
Message-ID: <6802.c343579067@nixpkgs.nixlore.dev>
In-Reply-To: <6802@nixpkgs.nixlore.dev>
References: <6802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6802#issuecomment-343579067
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What problems?

The problem is that the (choice of) hardware that you run the operating system on is inherently impure, as in, if you change your video card, we can't emulate the old one to support packages that have been built with `libGL.so` that ships with the driver, meaning that packages that were compiled before that would break.

The idea of an operating system is to abstract away hardware differences, and if NixOS were to use OpenGL purely, it wouldn't do a good job at being an operating system.

If there had been such problem with any other device, say, network card, then swapping card with the new one would break all packages that have been built with the old card in mind. Fortunately, we don't have to do that, Linux streamlines most of driver madness.
