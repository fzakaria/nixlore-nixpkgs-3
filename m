From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pwsafe stopped working
Date: Fri, 13 Apr 2018 14:37:35 +0000
Message-ID: <38727.c381155897@nixpkgs.nixlore.dev>
In-Reply-To: <38727@nixpkgs.nixlore.dev>
References: <38727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38727#issuecomment-381155897
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>One possible explanation is some kind of impurity (a dependency that is not explicitly listed) which results in a non-deterministic build.

I would start with runtime environment variables, to be hones. Starting with `$LANG`/`$LC_ALL` maybe (try setting them to `en_US.UTF-8`?)
