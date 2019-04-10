From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tahoe-lafs: clean up inputs
Date: Wed, 10 Apr 2019 14:50:24 +0000
Message-ID: <59231.c481723376@nixpkgs.nixlore.dev>
In-Reply-To: <59231@nixpkgs.nixlore.dev>
References: <59231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59231#issuecomment-481723376
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Tahoe-lafs seems to build fine on the aarch64 Hydra machine: https://hydra.nixos.org/build/91870347
> > You're sure this change is needed?
> 
> I'm sure of very little. But the build clearly fails in my environment.

Maybe I should make it more clear that this build happens in the context of building an aarch64 sd-image?  Could that make some difference?  Like ... the normal/hydra build drags in the wheel dependency by accident somehow so the build works but without the explicit declaration it fails when the sd-image build fails to provide the dependency?

I don't know, wildly guessing here.
