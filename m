From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xapian: 1.4.9 -> 1.4.10
Date: Mon, 25 Feb 2019 17:09:31 +0000
Message-ID: <55624.c467094279@nixpkgs.nixlore.dev>
In-Reply-To: <55624@nixpkgs.nixlore.dev>
References: <55624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55624#issuecomment-467094279
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh no! Well I'm not seeing the issue locally (below) but if this
reliably breaks things for you and older version works fine maybe
there's something more to be investigated here.
```
$ lddtree $(which notmuch)|grep xapian
        libxapian.so.30 => /nix/store/2qbgs9m7kpzw4aqdi0i803qyn49yiznx-xapian-1.4.10/lib/libxapian.so.30
$ notmuch count date:2018..
254621
```
2017/2019 work similarly with larger/smaller values as one'd expect.

I don't know what literally using `date:year..` is supposed to do,
but just in case I tried that too and it appears to do the same as `date:2018..` (same output as shown above)?

LMK if there's anything I can help test or even just progress of resolving this for you-- that's a pretty serious break :/.

On Sun, 24 Feb 2019 10:29:00 -0800, William Casarin <notifications@github.com> wrote:
> after chatting with the xapian people this might just be an issue with my database for some reason. @dtzWill let me know if this still works for you and then you can disregard this.
>
> --
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/55624#issuecomment-466802663Non-text part: text/html
