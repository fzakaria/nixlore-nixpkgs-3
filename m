From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-prefetch-git: fails with rev containing "/"
Date: Thu, 17 Mar 2016 18:56:33 +0000
Message-ID: <13921.c198033720@nixpkgs.nixlore.dev>
In-Reply-To: <13921@nixpkgs.nixlore.dev>
References: <13921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13921#issuecomment-198033720
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I guess there is effectively a problem located at [1], where we do not assume the `-` to be a valid token for the branch name.

[1] https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchgit/nix-prefetch-git#L273
