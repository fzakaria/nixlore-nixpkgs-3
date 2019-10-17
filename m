From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python: package set updates primarily for Python 3.8 support
Date: Thu, 17 Oct 2019 09:37:18 +0000
Message-ID: <71222.c543093035@nixpkgs.nixlore.dev>
In-Reply-To: <71222@nixpkgs.nixlore.dev>
References: <71222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71222#issuecomment-543093035
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About zope. I checked, and it appears they're migrating to the ~correct~ approach using `__import__('pkg_resources').declare_namespace(__name__)` but not all packages are using it yet it seems.

Don't know why they went straight for ` from pkgutil import extend_path
 __path__ = extend_path(__path__, __name__)` instead.
