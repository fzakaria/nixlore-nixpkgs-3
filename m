From: "vmandela" <vmandela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs-ycmd test failures
Date: Mon, 03 Jul 2017 11:34:06 +0000
Message-ID: <26944.c312622596@nixpkgs.nixlore.dev>
In-Reply-To: <26944@nixpkgs.nixlore.dev>
References: <26944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26944#issuecomment-312622596
X-GitHub-Login: vmandela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some digging and found that the issue was due to proxy configuration on my system. emacs-ycmd tries to contact the ycmd server using 127.0.0.1:<port num>. The NO_PROXY environment variable on my system contained localhost but not 127.0.0.1. The communication between the ycmd server and emacs-ycmd was broken but there was no indication of this in the emacs-ycmd logs. The issue went away once I added 127.0.0.1 to the NO_PROXY variable.

This was the issue that had the pointers.
https://github.com/abingham/emacs-ycmd/issues/404

@cstrahan  Thank you very much for your time.
