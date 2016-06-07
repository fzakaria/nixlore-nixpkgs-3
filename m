From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Improvements for FHS user chrootenv
Date: Tue, 07 Jun 2016 11:13:11 +0000
Message-ID: <16030.c224250191@nixpkgs.nixlore.dev>
In-Reply-To: <16030@nixpkgs.nixlore.dev>
References: <16030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16030#issuecomment-224250191
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor Yes, GCC-the-compiler is removed to save disk space, likewise absence of `dev` outputs. I expect that there is non-negligible amount of those who use `buildFHSUserEnv` just to run software, and while you can add `gcc` or `dev` outputs trivially in your expression, it's impossible to _not_ install them if they are listed by default.

Concerning `CHROOTENV_EXTRA_BINDS` -- I'll make it so some message like "discussed for deprecation; if you use it, drop a note in this issue" is printed for now.
