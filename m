From: "iv-nn" <iv-nn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maki: init at 0.8.3
Date: Fri, 01 Jan 2027 14:05:18 +0000
Message-ID: <608661.c8282719700@nixpkgs.nixlore.dev>
In-Reply-To: <608661@nixpkgs.nixlore.dev>
References: <608661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608661#issuecomment-8282719700
X-GitHub-Login: iv-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would encourage to have these changes be added from my PR
> 
> https://github.com/NixOS/nixpkgs/pull/562625/changes#diff-c96f86eab25f59092b53f4397aff45723d43c19acf0ff9ae5df2c23885d3fcbdR50-R57

What do you think of @teto's [comment](https://github.com/NixOS/nixpkgs/pull/562625/changes#r4411717484)?

On one hand I agree that's it's a very useful tool and maki's config even has the [rtk settings default to true](https://maki.sh/docs/configuration/#agent).

But on the other hand it's still an optional dependency and I don't know if you we should silently install dependencies the user has not asked for. Maybe there is or will be a better alternative to rtk that the user would want to use instead. Maybe this should just be in the package documentation somewhere.
And I was thinking of making a home-manager module and I think this would be a better place to handle this, like some `programs.maki.withRtk` setting.
