From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.pkgs.dm-sonnet: 1.30 -> 1.33
Date: Wed, 26 Jun 2019 14:22:09 +0000
Message-ID: <63809.c505897649@nixpkgs.nixlore.dev>
In-Reply-To: <63809@nixpkgs.nixlore.dev>
References: <63809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63809#issuecomment-505897649
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note it is actually the `dist-info` folder. This folder is created by the build-manager, so `setuptools`, or `pip`. In this case, Bazel should do that.

In the past I've encountered similar issues where upstream was using some other kind of build-system, thus not creating that folder. At the time they also provided a `setuptools` method for building, so I used that instead.

In your case I suppose `bazel` must have a way to create such a folder when install the artifact (a `.whl`?) with `pip`.
