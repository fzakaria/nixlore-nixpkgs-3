From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KSycoca database breaks when XDG_DATA_DIRS is too large
Date: Thu, 28 Apr 2016 12:17:58 +0000
Message-ID: <15044.c215406282@nixpkgs.nixlore.dev>
In-Reply-To: <15044@nixpkgs.nixlore.dev>
References: <15044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15044#issuecomment-215406282
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is a different cache created for each different XDG_DATA_DIRS value.

That actually makes our cache-invalidation problem much worse because we cannot simply regenerate the cache at login with `kbuildsycoca5`. We will probably have to go back to generating a read-only cache for each package at build-time.
