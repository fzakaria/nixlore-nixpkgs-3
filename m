From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/local: deprecate provider
Date: Thu, 02 Apr 2020 06:54:07 +0000
Message-ID: <84019.c607657553@nixpkgs.nixlore.dev>
In-Reply-To: <84019@nixpkgs.nixlore.dev>
References: <84019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84019#issuecomment-607657553
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We shouldn't do this, because geoclue could be used by many different services, independently of whether the user wants to use it for their location. `location.*` is used to control how the system should figure out where the user is located. If this is set to `geoclue`, geoclue *needs* to be enabled. But it can also be enabled without using it for the users location.
