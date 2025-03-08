From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scarab: Add version test
Date: Sat, 08 Mar 2025 15:24:14 +0000
Message-ID: <345209.c2708352317@nixpkgs.nixlore.dev>
In-Reply-To: <345209@nixpkgs.nixlore.dev>
References: <345209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345209#issuecomment-2708352317
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250308152414.2G7ih-VTnkpJe-NRJnR0tR9yqdMVfbeUD6i3ttQeiSY@z>

We are not going to boot up a VM to run the version test for a program.

> Unhandled exception. System.UnauthorizedAccessException: Access to the path '/homeless-shelter' is denied.

This means HOME needs to be set in testVersion. Or you just use `pkgs.runCommand` directly.
