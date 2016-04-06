From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for release-16.03 branch
Date: Wed, 06 Apr 2016 11:56:13 +0000
Message-ID: <13559.c206335819@nixpkgs.nixlore.dev>
In-Reply-To: <13559@nixpkgs.nixlore.dev>
References: <13559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13559#issuecomment-206335819
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see the following transient errors:
- [error: unit ‘multi-user.target’ is inactive and there are no pending jobs](http://hydra.nixos.org/build/34115659/nixlog/2/raw)
- [udevadm settle timeouting](http://hydra.nixos.org/build/33987080/nixlog/1/tail-reload)
- [mdadm failing with code 1](http://hydra.nixos.org/build/34030549/nixlog/19)

I'm going to increase timeout for udevadm settle, but for the rest of them no idea yet.
