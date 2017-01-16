From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: Fix sieve scripts
Date: Mon, 16 Jan 2017 02:37:28 +0000
Message-ID: <21864.c272761113@nixpkgs.nixlore.dev>
In-Reply-To: <21864@nixpkgs.nixlore.dev>
References: <21864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21864#issuecomment-272761113
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to be clear, the `preStart` script is already manually compiling the sieve scripts after copying them into the state directory.  But that happens so fast that the source file and the compiled file have the same timestamp.  When Dovecot goes to use the sieve script it sees they have the same timestamp and tries to automatically recompile the source file but can't due to limited permissions (when in delivery mode).  This is probably a bug in Dovecot.

Another solution might be to just compile the sieve scripts from the Nix store and store the compiled output in the state directory.  I haven't tested this so I don't know if Dovecot supports a directory with compiled sieve scripts where the source files are missing.
