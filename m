From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chroot-env: simplify, clean directories structure
Date: Sun, 11 Oct 2015 19:14:34 +0000
Message-ID: <10320.c147236622@nixpkgs.nixlore.dev>
In-Reply-To: <10320@nixpkgs.nixlore.dev>
References: <10320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10320#issuecomment-147236622
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @abbradar. I didn't know "pkgs" was deprecated, so on first test this change broke my setup. But after changing `pkgs = [ ... ];` in my expression to `targetPkgs = pkgs: with pkgs; [ ... ]` things worked.

If I have anything to comment it would be to please keep "pkgs" working, if it isn't too much hassle. (Or throw some error message if it is used?) Well, I guess it's not a big deal if we have up-to-date documentation.
