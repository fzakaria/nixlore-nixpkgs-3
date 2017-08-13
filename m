From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs doesn't follow Xresources settings on nixos-unstable
Date: Sun, 13 Aug 2017 03:30:51 +0000
Message-ID: <28221.c322019601@nixpkgs.nixlore.dev>
In-Reply-To: <28221@nixpkgs.nixlore.dev>
References: <28221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28221#issuecomment-322019601
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main advantage of the Xresources method is that Emacs will turn off those things before it even creates the frame, potentially giving faster startup.

A few debugging things to try:

```sh
$ xrdb -query
```

and in Emacs:

```lisp
(x-get-resource "cursorBlink" "CursorBlink")
```
