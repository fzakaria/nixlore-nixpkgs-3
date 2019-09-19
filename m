From: "Ambrevar" <Ambrevar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add the browser `next`
Date: Thu, 19 Sep 2019 16:06:15 +0000
Message-ID: <68453.c533200666@nixpkgs.nixlore.dev>
In-Reply-To: <68453@nixpkgs.nixlore.dev>
References: <68453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68453#issuecomment-533200666
X-GitHub-Login: Ambrevar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No you don't need init.lisp.

If you can display the minibuffer, then webkitgtk is working (the
minibuffer is a webview).

Just got a hunch: try browsing http://imdb.com (not HTTPS).
I can think of 2 possible issues:

- The 'Cannot create EGL window surface: EGL_BAD_MATCH' hints that
  hardware acceleration is failing on your hardware.  You'll probably
  have the same issue with other browsers like Epiphany.  Which video
  driver do you have?

- An HTTPS issue (although this should print "Unacceptable TLS certificate).
