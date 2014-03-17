From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: Confusion around the "su" command
Date: Mon, 17 Mar 2014 06:41:15 +0000
Message-ID: <1877.c37788499@nixpkgs.nixlore.dev>
In-Reply-To: <1877@nixpkgs.nixlore.dev>
References: <1877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1877#issuecomment-37788499
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wkennington, yes this should fix #1813. The question is how it should be solved. The most reasonable solution, I think, is to split the `shadow` package into a user management part and a `su` part (with the multiple output feature of nix). Then the `su` part could be added unconditionally to `systemPackages`, and the user management part only if `mutableUsers` is true. Then, for good manners we should also remove `su` from `util-linux'. @edolstra, any opinions on this solution?
