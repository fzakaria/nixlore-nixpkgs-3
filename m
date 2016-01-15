From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use nix-env from regular user
Date: Fri, 15 Jan 2016 08:15:18 +0000
Message-ID: <12399.c171898567@nixpkgs.nixlore.dev>
In-Reply-To: <12399@nixpkgs.nixlore.dev>
References: <12399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12399#issuecomment-171898567
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To clarify, I've SSH'ed in as root, and did su sven to drop down to the user.

That seems to be the problem. When I `su myUser` from root, the env variables aren't correctly set up; in particular, `$NIX_REMOTE` is missing. With normal login all works fine for me.
