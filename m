From: "fredcy" <fredcy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs does not find my home directory on non-nixos (solution: install nscd)
Date: Mon, 22 Jan 2024 19:09:00 +0000
Message-ID: <12335.c1904633876@nixpkgs.nixlore.dev>
In-Reply-To: <12335@nixpkgs.nixlore.dev>
References: <12335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12335#issuecomment-1904633876
X-GitHub-Login: fredcy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My LD_LIBRARY_PATH hack just above has the bad side-effect of hosing up user id lookup in subshells run from emacs.

Edit: I got it to work well using LD_PRELOAD (on an RHEL 8.9 server):

```
LD_PRELOAD=/usr/lib64/libnss_sss.so.2 emacs
```
