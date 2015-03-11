From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromGitHub sha256 checksum error
Date: Wed, 11 Mar 2015 06:18:17 +0000
Message-ID: <6750.c78211260@nixpkgs.nixlore.dev>
In-Reply-To: <6750@nixpkgs.nixlore.dev>
References: <6750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6750#issuecomment-78211260
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `nix-prefetch-git` to figure out the sha256 to use in your expression (or just look at the error message; that's what I do). `fetchFromGitHub` uses `fetchzip` to hash the contents of the tarball as opposed to the tarball itself, which as you noted will vary between downloads.
