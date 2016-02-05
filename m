From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add django-hijack and dependencies
Date: Fri, 05 Feb 2016 07:52:47 +0000
Message-ID: <12820.c180241527@nixpkgs.nixlore.dev>
In-Reply-To: <12820@nixpkgs.nixlore.dev>
References: <12820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12820#issuecomment-180241527
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why are you using `makeOverridable`? Is that because you would like those packages to work with all versions of `django`? If that's the case, then please let the user do a `pkgs.overridePackages` instead.
I saw that there are a couple more django packages which use `makeOverridable` but in my opinion we should get rid of that.
