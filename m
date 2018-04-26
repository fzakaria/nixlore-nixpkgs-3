From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introducing NetBSD userland
Date: Thu, 26 Apr 2018 16:38:06 +0000
Message-ID: <38822.c384708173@nixpkgs.nixlore.dev>
In-Reply-To: <38822@nixpkgs.nixlore.dev>
References: <38822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38822#issuecomment-384708173
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried switching to using these (still might for getent/getconf), but ran into troubles with `netbsd.fts` building `libselinux`:
* Seems to be misising includes, although documentation suggests `fts.h` expects code to include some things first.  Haven't investigated, because
* Seems to expect `__RENAME` macro from `<sys/cdefs.h>` which doesn't appear to be present in anyone's definition other than netbsd's own cdefs.

Thoughts?
