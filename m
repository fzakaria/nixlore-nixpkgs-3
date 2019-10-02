From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: propagate setuptools
Date: Wed, 02 Oct 2019 12:03:20 +0000
Message-ID: <68314.c537460903@nixpkgs.nixlore.dev>
In-Reply-To: <68314@nixpkgs.nixlore.dev>
References: <68314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68314#issuecomment-537460903
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @worldofpeace in my opinion they should if they have a runtime dependency on it.
> 
> Setuptools is typically available as its the first thing one installs because its used as build system for 99% of the Python packages out there. Having it as build-system does not mean it should be available as a run-time dependency, although that assumption is made as we're seeing. There isn't really a rule about this, but given that multiple build systems are now supported by upstream, this is something that needs to get attention because it would be silly to keep having these build-systems as runtime dependencies.

Precisely, I'm thinking the same thing here. Plus we have purity so we don't just rely on things being installed.

Would it be worth making some turning points in the python packaging ecosystem? As you've said, the reality of there being multiple builds system makes this assumption on setuptools invalid.
