From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundler: 1.14.6 -> 1.16.1
Date: Wed, 20 Dec 2017 10:00:33 +0000
Message-ID: <30881.c353019419@nixpkgs.nixlore.dev>
In-Reply-To: <30881@nixpkgs.nixlore.dev>
References: <30881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30881#issuecomment-353019419
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably remove gitlab from the package set. It's a large piece of software with all sorts of dependencies and ruby omnibus (which is it's own shade of hell). Each dependency change makes the upgrade difficult. Or use the debian package and buildFHS, they already bundle all the dependencies anyways.

Personally I would use the Docker image version since it's shipped by gitlab with timely security updates and has been tested thoroughly.
