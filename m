From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Mesos: 26.0 -> 27.1
Date: Sun, 06 Mar 2016 04:28:09 +0000
Message-ID: <13381.c192802787@nixpkgs.nixlore.dev>
In-Reply-To: <13381@nixpkgs.nixlore.dev>
References: <13381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13381#issuecomment-192802787
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated this PR and am going to recommend merging this even before 27.2 comes out because there are a number of critical issues that I have fixed.
- mesos-slave segfaults on start because of trying to detect systemd.
- Starting commands using the shell fails because `/bin/sh` doesn't exist.
