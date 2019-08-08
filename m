From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Use openssl 1.1 by default
Date: Thu, 08 Aug 2019 20:53:07 +0000
Message-ID: <22357.c519683341@nixpkgs.nixlore.dev>
In-Reply-To: <22357@nixpkgs.nixlore.dev>
References: <22357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22357#issuecomment-519683341
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also don't think this should be closed.

AFAIK we don't have another PR of this kind and this change **is very important** if we want to avoid having an end-of-life version in 19.09:

https://www.openssl.org/source/:
> Note: The latest stable version is the 1.1.1 series. This is also our Long Term Support (LTS) version, supported until 11th September 2023. Our previous LTS version (1.0.2 series) will continue to be supported until 31st December 2019 (security fixes only during the last year of support). The 1.1.0 series is currently only receiving security fixes and will go out of support on 11th September 2019. All users of 1.0.2 and 1.1.0 are encouraged to upgrade to 1.1.1 as soon as possible. The 0.9.8, 1.0.0 and 1.0.1 versions are now out of support and should not be used.

Also: I though the target version of this PR was changed from 1.1.0 to 1.1.1 (or at least that there was a statement in some comment, but I didn't find it anymore :o), but looking at the current version it still seems to be based on 1.1.0 (but I might be wrong here, I only had a quick look with the web interface and this PR is too big for that).
