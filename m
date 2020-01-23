From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyenchant: Fix for darwin/macOS
Date: Thu, 23 Jan 2020 02:08:21 +0000
Message-ID: <78341.c577472383@nixpkgs.nixlore.dev>
In-Reply-To: <78341@nixpkgs.nixlore.dev>
References: <78341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78341#issuecomment-577472383
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

an env var will only be present while the build is taking place. When consuming a package (like with nix-shell), it will not be present. If you need something to have persistence, you need to patch the source with a python package
