From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] upwork: init at 5.3.3-883
Date: Thu, 16 Apr 2020 21:22:20 +0000
Message-ID: <85396.c614903302@nixpkgs.nixlore.dev>
In-Reply-To: <85396@nixpkgs.nixlore.dev>
References: <85396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85396#issuecomment-614903302
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In a pure shell however, the symlink gives the same "No protocol specified" error.
> 
> Tested with `HOME="$(mktemp -d)" nix-shell --pure`

thats because there's not a `/etc/protocols` in a sandbox, this is a known-issue see https://github.com/NixOS/nix/issues/1238

it's unfortunate, but just a lot of GUI applications need some impurity to work
