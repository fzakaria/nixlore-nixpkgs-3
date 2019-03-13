From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: make symlinks in `/etc` relative (except `/etc/static`)
Date: Wed, 13 Mar 2019 08:50:26 +0000
Message-ID: <54980.c472332371@nixpkgs.nixlore.dev>
In-Reply-To: <54980@nixpkgs.nixlore.dev>
References: <54980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54980#issuecomment-472332371
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@layus there is also `namei` util, which I thought would be useful to reuse.

This has to be solved in some other way. Currently "static" files are checked by being symlink to `/etc/static`, but they can also be checked if those exist in some file `etc-static-list`. So etc-builder should build list of static files, which it can then use to remove unreferenced files.
