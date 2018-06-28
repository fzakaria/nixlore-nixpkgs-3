From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Sage on nixos
Date: Thu, 28 Jun 2018 19:40:48 +0000
Message-ID: <39981.c401149892@nixpkgs.nixlore.dev>
In-Reply-To: <39981@nixpkgs.nixlore.dev>
References: <39981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39981#issuecomment-401149892
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://git.sagemath.org/sage.git/patch?id=d6ad2e2ccd7bce3c46cd2ae2f349941808d4d825 seems to be 404

I've fixed that link. I'm not entirely sure what caused that, but I've seen similar things happen before with the sage git server. I think it garbage-collects PR/ticket branches on force push or something.

Can we rely on hydras caching here or should I add all those patches to the `patches` folder? My goal is to ideally not have any patches in the `nixPatches` category for the next release (still in the process of upstreaming). But package-update backports will always be necessary.

@GrahamcOfBorg build sage.lib
