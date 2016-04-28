From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python: support installing wheels
Date: Thu, 28 Apr 2016 09:44:14 +0000
Message-ID: <15010.c215369512@nixpkgs.nixlore.dev>
In-Reply-To: <15010@nixpkgs.nixlore.dev>
References: <15010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15010#issuecomment-215369512
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I explained in the opening post, my intention is to add also support for Flit packages (#14945).
These are simple Python-only packages with a declarative specification of its dependencies. So far all Flit packages that I've needed were published on PyPI as wheels. 

Therefore, we could get away with adding support for installing wheels, but not Flit packages. In that case, it is indeed possible to detect whether `src` is a wheel as @adnelson suggested. 

Because wheels-only packages are still so rare, I'm fine with just adjusting the expressions for the specific packages. We can always consider this again later.
