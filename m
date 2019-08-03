From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sage: add patch to debug transient issue
Date: Sat, 03 Aug 2019 18:20:10 +0000
Message-ID: <65802.c517944674@nixpkgs.nixlore.dev>
In-Reply-To: <65802@nixpkgs.nixlore.dev>
References: <65802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65802#issuecomment-517944674
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps you know (easily) how to disable the cleaning? It actually doesn't make much sense to me to clean logs of failed tests, but what do I know about this...

I think the reason that the cleanup is not specific for the tests. Its actually jmol that prints that line, and sage just cleans up after every subprocess it launches.

I've pushed a [commit](https://github.com/NixOS/nixpkgs/pull/65802/commits/942fbd3298ae375522363fdf8cc129b9f9b58c92) to this PR that patches sage to disable cleanup.
