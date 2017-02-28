From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: use makeExtensible
Date: Tue, 28 Feb 2017 06:50:03 +0000
Message-ID: <23192.c282957699@nixpkgs.nixlore.dev>
In-Reply-To: <23192@nixpkgs.nixlore.dev>
References: <23192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23192#issuecomment-282957699
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding is that this patch conflicts in scope with https://github.com/NixOS/nixpkgs/pull/22613, i.e. both patches fix the unexpected lack of nesting in overrideCabal. The difference is just that https://github.com/NixOS/nixpkgs/pull/22613 -- which was merged yesterday -- fixes it internally within the Haskell infrastructure whereas this patch fixes it by, essentially, moving away from our own homegrown overrideCabal function and towards the "standard" extends function provided by lib.

Now, if we"re merging this patch, it seems silly to merge https://github.com/NixOS/nixpkgs/pull/22613 as well, i.e. I'd rather not deprecate and fix overrideCabal at the same time.

Am I interpreting this situation correctly?
