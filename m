From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virtscreen: init at 0.3.1
Date: Sun, 06 Jan 2019 02:39:52 +0000
Message-ID: <53472.c451710135@nixpkgs.nixlore.dev>
In-Reply-To: <53472@nixpkgs.nixlore.dev>
References: <53472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53472#issuecomment-451710135
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/NixOS/nixpkgs/pull/53472#discussion_r245494018
>  but I couldn't get it to work, no tests would be run and it didn't seem like there were any tests there at that point.

This is totally correct, because after inspecting the archive nix fetched, they're no tests :smile: 
Though they should be there, so we should switch from using `fetchPypi` to `fetchFromGitHub` since they're distributed there.

Also add a comment above it with "No tests in PyPI tarball".
