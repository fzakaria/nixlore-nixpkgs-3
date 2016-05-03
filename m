From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Just strip everything by default
Date: Tue, 03 May 2016 09:30:16 +0000
Message-ID: <15087.c216478162@nixpkgs.nixlore.dev>
In-Reply-To: <15087@nixpkgs.nixlore.dev>
References: <15087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15087#issuecomment-216478162
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That was fast :-). No, as I explain above, I have done little testing on this (because I do not know how, except rebuilding my whole system). I actually started a `nix-build -A stdenv` and stopped it after some time because everything was going well. Not much of a test.

Now, I have no idea how a line like `mkdir: cannot create directory '/nix-support': Permission denied` can be related to this. I can however reproduce the bug locally with a simple `nix-build -A zlib` on branch staging.
Trying to investigate the issue...
