From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PYTHONPATH handling in neovim breaks YouCompleteMe
Date: Tue, 09 Jul 2019 13:48:06 +0000
Message-ID: <64048.c509649611@nixpkgs.nixlore.dev>
In-Reply-To: <64048@nixpkgs.nixlore.dev>
References: <64048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64048#issuecomment-509649611
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Leaking of `PYTHONHOME` is a problem. The solution is in my opinion https://github.com/NixOS/nixpkgs/pull/25985. It also uses an environment variable but then unsets it. Of course, this will break cases where subprocesses do need to invoke Python with these `site-packages` but instead point to the unwrapped versions. Wrapping sucks.
