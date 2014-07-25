From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix trackpoint configuration on some systems
Date: Fri, 25 Jul 2014 15:49:25 +0000
Message-ID: <3370.c50167666@nixpkgs.nixlore.dev>
In-Reply-To: <3370@nixpkgs.nixlore.dev>
References: <3370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3370#issuecomment-50167666
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found a working solution which also handles system restarts. Instead of simply echoing our settings to the filesystem (and hoping that our trackpoint device already exist) we wait for the trackpoint device and then apply our settings. 

I found this solution in a [blog post](http://art.ified.ca/?m=201202) and a few mailing lists. I think this is the best variant to configure the trackpoint
