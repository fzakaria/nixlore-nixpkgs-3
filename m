From: "stesie" <stesie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] MacOS support for gn and v8_6_x
Date: Tue, 17 Oct 2017 08:50:29 +0000
Message-ID: <30419.rc145065462@nixpkgs.nixlore.dev>
In-Reply-To: <30419.rc145063763@nixpkgs.nixlore.dev>
References: <30419@nixpkgs.nixlore.dev> <30419.rc145063763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30419#discussion_r145065462
X-GitHub-Login: stesie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gn/apple_apsl.patch b/pkgs/development/tools/build-managers/gn/apple_apsl.patch
> @@ -0,0 +1,786 @@
> +diff -uNr a.orig/third_party/apple_apsl/CFBase.h a/third_party/apple_apsl/CFBase.h

well, generally yes.

After all the patch is actually sources from Google's third_party repository. The problem with the repository is that it's currently ~2,5GB in size.

So I see three, maybe four options:

* just clone the repository and ignore the traffic
* use patch included with nixpkgs (like currently done)
* host patch somewhere else and use `fetchpatch` (question is where to host)
* create new github repo and put that stuff there

Problem with the latter two is that I'd have to put that stuff somewhere and link to there. I don't expect many changes to those, yet I'd have to update the resources ... or someone else host them at yet another place

I'm uncertain what the best option is ...
