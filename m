From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compiling for mingw doesn't find gcc DLLs
Date: Sun, 15 Apr 2018 21:40:45 +0000
Message-ID: <38451.c381440242@nixpkgs.nixlore.dev>
In-Reply-To: <38451@nixpkgs.nixlore.dev>
References: <38451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38451#issuecomment-381440242
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on older nixos (before cross-compilation changes in the last two releases or so)
compiling hello.exe worked fine.
the idea was that all dependencies (dll files) were recursively copied to the same bin directory
as the executable.  this is because on windows, current directory is searched by default
and it does not need any special configuration to find the dll files.
i do not think that moving the dependencies to a different directory is a good idea.
