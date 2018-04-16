From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc 2.27 breaks locale support
Date: Mon, 16 Apr 2018 22:29:25 +0000
Message-ID: <38991.c381770321@nixpkgs.nixlore.dev>
In-Reply-To: <38991@nixpkgs.nixlore.dev>
References: <38991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38991#issuecomment-381770321
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah! Figured it out. If you have `LOCALE_ARCHIVE` pointing to a pre-2.27 archive, you get this issue. We do have version-specific variants of `LOCALE_ARCHIVE`, so there are a few options I can see

* Do nothing. glibc 2.27 broke locale backwards compat and we just need users to run in a consistent environment
* Switch NixOS on release-18.03 to set `LOCALE_ARCHIVE_2_11` (which is the version-specific env var from 2.11 through 2.26)
* Have NixOS on release-18.03 set `LOCALE_ARCHIVE_2_27`, which will require building glibc 2.27 locales there.
