From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stripping in multiple-output derivations
Date: Mon, 13 May 2013 13:09:12 +0000
Message-ID: <529.c17810267@nixpkgs.nixlore.dev>
In-Reply-To: <529@nixpkgs.nixlore.dev>
References: <529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529#issuecomment-17810267
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, May 13, 2013 at 06:05:36AM -0700, Bjørn Forsman wrote:

> strip follows the symlink, like any program that does not actively try to manipulate symlinks. So nothing bad will happen.

Well, changing a file through its fd, makes it prone to file destruction, as
journaling operations won't cover this, usually, and ENOSPC may happen. So it's
also normal that a file that meants to completely modify a file that it simply
creates a tmp one, and then moves the new one over the old. If the old were a
symlink, the symlink would be destroyed.

I expected more the 'mv' behaviour destroying the symlink, than what strip does.
:)
