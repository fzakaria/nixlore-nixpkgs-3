From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Designing a port-knocking NixOS module
Date: Wed, 22 Jul 2015 07:47:14 +0000
Message-ID: <8938.c123596747@nixpkgs.nixlore.dev>
In-Reply-To: <8938@nixpkgs.nixlore.dev>
References: <8938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8938#issuecomment-123596747
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you please rephrase the whole thing about `allowedTCP*` rules? I personally didn't understand anything.

I think one may want to open 10 tcp ports, and only 5 of them with port knocking. I don't understand your problems with `allowedTCP*` rules. Port knocking and opened ports are not exclusive.

Also `networking.portknocking` is too generic I think, there may be several services providing it. I'd treat this service like anything else: `services.knockknock`.
