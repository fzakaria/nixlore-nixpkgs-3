From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing NixOS in a container with a non-NixOS host is painful
Date: Thu, 22 Feb 2018 21:52:01 +0000
Message-ID: <9884.c367834678@nixpkgs.nixlore.dev>
In-Reply-To: <9884@nixpkgs.nixlore.dev>
References: <9884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9884#issuecomment-367834678
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nspawn code searching for the init system, which does not check `/init` but `/sbin/init`, can be found at https://github.com/systemd/systemd/blob/476f65f98a60b070bfec85842f220f0d37819f7f/src/nspawn/nspawn.c#L2477
