From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: Fix sieve scripts
Date: Mon, 16 Jan 2017 02:31:08 +0000
Message-ID: <21864.c272760388@nixpkgs.nixlore.dev>
In-Reply-To: <21864@nixpkgs.nixlore.dev>
References: <21864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21864#issuecomment-272760388
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dovecot compares the time stamps of the sieve source files and compiled scripts.  If the source file is newer than the compiled file Dovecot will attempt to recompile.  But, when it does, it's already running as another user and doesn't have permission to write to the sieve directory.

This change ensures that the source files will *always* have a time stamp that is older than the compiled version so Dovecot won't try to recompile on the fly.  (Which isn't needed since they are compiled by the pre-start script.)
