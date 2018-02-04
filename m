From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs as a service: set EDITOR in tty and set VISUAL
Date: Sun, 04 Feb 2018 10:19:06 +0000
Message-ID: <34467.c362896092@nixpkgs.nixlore.dev>
In-Reply-To: <34467@nixpkgs.nixlore.dev>
References: <34467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34467#issuecomment-362896092
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rvl To be clear: EDITOR *is* set by NixOS for me, just not in a tty.
I figured out why VISUAL was set to nano: it was in my ``.zprofile``.

``git commit`` will use VISUAL and fall back to EDITOR if it's not set, so I still suggest we set VISUAL in emacs.nix.
