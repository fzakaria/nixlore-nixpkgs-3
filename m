From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [WIP] Home Assistant
Date: Thu, 18 Jan 2018 10:33:32 +0000
Message-ID: <33675.c358605975@nixpkgs.nixlore.dev>
In-Reply-To: <33675@nixpkgs.nixlore.dev>
References: <33675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33675#issuecomment-358605975
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda I think having the following would be good:
- add a `skip-pip ? true` parameter. By default it won't fetch, but if one wants it they can override the expression easily and use that feature.
- add a `extraPackages ? x: []` parameter, which is a lambda like `withPackages` that selects packages from the same package set that is used to build `home-assistant`. One can then add packages to home-assistant by first overriding the python package set, and then overriding the home-asssistant expression to add packages with the lambda. The reason for the lambda is to guarantee a working package set.
