From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundler hash error on 15.09
Date: Wed, 13 Jan 2016 20:44:59 +0000
Message-ID: <12370.c171426964@nixpkgs.nixlore.dev>
In-Reply-To: <12370@nixpkgs.nixlore.dev>
References: <12370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12370#issuecomment-171426964
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's using `fetchgit` with `leaveDotGit = true`, which is known (https://github.com/NixOS/nixpkgs/issues/8567) to be unreliable: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/ruby/bundler-head.nix#L5-L10

This might also be a dupe of #9005.
