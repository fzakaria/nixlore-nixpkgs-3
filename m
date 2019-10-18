From: "juselius" <juselius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add tokenTtl option to kubernetes-dashboard.
Date: Fri, 18 Oct 2019 14:02:52 +0000
Message-ID: <55835.c543761787@nixpkgs.nixlore.dev>
In-Reply-To: <55835@nixpkgs.nixlore.dev>
References: <55835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55835#issuecomment-543761787
X-GitHub-Login: juselius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mmahut I think I will retract this PR. I have started to think that the nixos kubernetes addon-manager is a bad idea. It's easy and more flexible to install everything using helm. 

The reason I dislike addon-manager is that it breaks with how the rest of the kubernetes system is managed. It's also really quite confusing if you happen to forget that a deployment is managed by the addon-manager, and all your modifications magically get nullified...
