From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] php.buildEnv: Make the exported php package overridable, improve handling of currently enabled extensions, etc
Date: Thu, 23 Apr 2020 11:21:45 +0000
Message-ID: <85026.c618344951@nixpkgs.nixlore.dev>
In-Reply-To: <85026@nixpkgs.nixlore.dev>
References: <85026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85026#issuecomment-618344951
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've changed `php.withExtensions` / `php.buildEnv` to accept a function with the named arguments `enabled` and `all`. This makes ignoring the currently enabled extensions more elegant:
```nix
php.withExtensions ({ all, ... }: with all; [ opcache imagick ])
```
and means that you don't have to care about the ordering of the arguments, just match their names.

I've also updated the documentation to reflect these changes.

@etu @aanderse @jtojnar Any objections, or should I go ahead and squash these changes? :)
