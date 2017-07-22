From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mailutils fails to build on master
Date: Sat, 22 Jul 2017 18:18:14 +0000
Message-ID: <27475.c317201058@nixpkgs.nixlore.dev>
In-Reply-To: <27475@nixpkgs.nixlore.dev>
References: <27475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27475#issuecomment-317201058
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that mailutils `configure` exports `POSIXLY_CORRECT=1` which disables Bash features relied upon by our wrappers. We can patch `configure` (or patch `m4/getopt.m4` and run `autoconf`), or add `set +o posix` to all the wrappers, or wrap bash that interprets wrappers with a script that sets `set +o posix`…
