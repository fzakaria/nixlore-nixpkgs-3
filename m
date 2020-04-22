From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/httpd: modernize module standards
Date: Wed, 22 Apr 2020 00:42:13 +0000
Message-ID: <85043.c617482517@nixpkgs.nixlore.dev>
In-Reply-To: <85043@nixpkgs.nixlore.dev>
References: <85043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85043#issuecomment-617482517
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Originally I was planning on leaving this unmerged for some time to allow for testing, but upon further contemplation I am thinking to merge this in the next couple days. The major change is as simple as `systemd.services.httpd.serviceConfig.User = lib.mkForce "root";` to undo and being in `master` will force more testing than might occur otherwise. We're early enough in the `20.09` release cycle that I feel confident this will be thoroughly tested in time.

If anyone has any major objections please speak up or in a few days time I'll be merging.

@Izorkin I'm still looking to reproduce your error (which is `NUR` related, presumably) so please get back to me when you can.
