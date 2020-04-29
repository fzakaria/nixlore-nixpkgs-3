From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change the order of locale archive search path
Date: Wed, 29 Apr 2020 21:30:22 +0000
Message-ID: <85823.c621475405@nixpkgs.nixlore.dev>
In-Reply-To: <85823@nixpkgs.nixlore.dev>
References: <85823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85823#issuecomment-621475405
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, to reiterate, I propose to swap the order of items 3 and 4 (from my first post) in the patch. The results will be as follows.

During build:

* Always set `LOCALE_ARCHIVE` to `${glibc.lib}/lib/locale/locale-archive`, i.e. the archive that only has C.utf8. (I believe this is the case already, but haven’t checked.)
* (Same as now.) Adding `glibcLocales` to inputs will override it with a real archive.

Due to `LOCALE_ARCHIVE` being always set to something, the order of 3 and 4 does not matter.

In runtime:

* (Same as now.) Use `LOCALE_ARCHIVE` if set.
* Otherwise fallback first to the system one (as, if it exists, it is likely more relevant for the user’s environment). Only if the system one is not found, fallback to the minimal one with only C.utf8. (This is what the change of the order is for.)
