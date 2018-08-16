From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] DataDog Agent v6
Date: Thu, 16 Aug 2018 16:07:14 +0000
Message-ID: <40399.c413598721@nixpkgs.nixlore.dev>
In-Reply-To: <40399@nixpkgs.nixlore.dev>
References: <40399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40399#issuecomment-413598721
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@coretemp Working on something else right now, can take a look at this tomorrow, but some small comments:

> the Host map in Datadog doesn't show the machine anymore after the upgrade

Depending on how your hosts were set up they may end up with new hostnames. This doesn't happen in my environments because we explicitly configure the hostnames used in Datadog, so I'm not sure if there is a difference in behaviour between this and the V5 module. Will check tomorrow.

> I think the package should be added to `environment.systemPackages` in the module

I'm not sure if it's common or expected for modules to install CLI tools system-wide, but I guess it makes sense here because of flares and retrieving the agent status. This should be a tiny change.

> sending a flare also doesn't work

What sort of error do you get?
