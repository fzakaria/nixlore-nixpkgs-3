From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove 7f
Date: Tue, 05 Jan 2016 02:51:04 +0000
Message-ID: <12151.c168877286@nixpkgs.nixlore.dev>
In-Reply-To: <12151@nixpkgs.nixlore.dev>
References: <12151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12151#issuecomment-168877286
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The node builder might be sticking "nodejs-" in front of the name, which then causes the shitty `nix-env` version-parsing logic (shitty because we need to do it, not because it's doing a bad job) to interpret 7f as a version of nodejs instead of a package. The logic apparently looks for the first hyphen followed by a numeric character.
