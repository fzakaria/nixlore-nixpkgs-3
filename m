From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helm3: init at 3.0.0 (help wanted)
Date: Sat, 23 May 2020 08:55:19 +0000
Message-ID: <73916.c633009771@nixpkgs.nixlore.dev>
In-Reply-To: <73916@nixpkgs.nixlore.dev>
References: <73916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73916#issuecomment-633009771
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Help wanted with rename output binary to helm3. I am new to nixpkgs (its my 2nd package, 1st isn't even merged yet). As said upper - both packages helm in nixpkgs (verions2) and helm3 needed. But with this default.nix this package produces executable output as 'helm' what conflicts with old helm package. I tried to rename output in different hooks like fixupPhase, and overriding installPhase but with no success. I think its quite simple to do, but I can't google anything or find in mans.

Yea it's a bit hard to explain why this failed, and it's definitely not ideal that you've had this experience - it shouldn't be that hard and not intuitive + undocumented. However, I once saw this working for someone:

https://github.com/NixOS/nixpkgs/pull/86927/files#diff-2663ae5d05323a4fc069b6f0f3e664fbR20

Question: If:
> From the user view, there is a need for both versions at the same time, cause most of Kubernetes clusters work with helm2, and new ones with helm3 at the same time.

Then what's so wrong about having it colliding with the helm2 ?
