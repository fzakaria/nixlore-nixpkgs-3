From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediawiki: 1.29.1 -> 1.31.1
Date: Mon, 03 Dec 2018 23:08:27 +0000
Message-ID: <51475.c443905540@nixpkgs.nixlore.dev>
In-Reply-To: <51475@nixpkgs.nixlore.dev>
References: <51475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51475#issuecomment-443905540
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This module is probably not fully functional anymore. The postgresql init may fail because it tries to run as root instead of the postgresql super user.

That is correct for new installations.  For existing installations which would get the security update they would continue as the table updates are done as the user configured in your configuration.nix.

I'm in the process of writing up docs to do a basic installation.

The howto covers that as:

[code]
su - postgres
createuser --interactive root

** rebuild goes here ** 

dropuser root
[/code]

Is that good? no.
Does it need to be fixed? yes.

It was on the list of things I was going to work on post-update.
