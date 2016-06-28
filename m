From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Just strip everything by default, fully tested version :-)
Date: Tue, 28 Jun 2016 15:41:47 +0000
Message-ID: <15339.c229089870@nixpkgs.nixlore.dev>
In-Reply-To: <15339@nixpkgs.nixlore.dev>
References: <15339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15339#issuecomment-229089870
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I should have done this before, but here are interesting statistics about usage of options related to stripping:
- `stripAllList`: 2 occurences (idris & samba)
- `stripDebugList`: 3 occurences (avr-gcc, syslinux & apache-httpd)
- `dontStrip = true`: 178 occurences !

There is no reason to prevent stripping debug symbols while stripping all afterwards.
The first if was therefore not very useful.
