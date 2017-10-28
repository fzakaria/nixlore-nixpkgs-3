From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild build` fails as user because of fail in tempdir()
Date: Sat, 28 Oct 2017 07:25:42 +0000
Message-ID: <29234.c340154949@nixpkgs.nixlore.dev>
In-Reply-To: <29234@nixpkgs.nixlore.dev>
References: <29234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29234#issuecomment-340154949
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered this issue several times as well. In my case the system is a NixOS VM I only contact over mosh.

There was no login session on the VM:

~~~
$ loginctl
   SESSION        UID USER             SEAT             TTY

0 sessions listed.
~~~

I then tried to trigger a session by connecting via ssh. In the original, still open, mosh session:

~~~
$ loginctl
   SESSION        UID USER             SEAT             TTY
        13       1100 coconnor

1 sessions listed.
~~~

And sure enough: nixos-rebuild works.

Interesting. Why would there be no session?
