From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: exec -a broken on coreutils
Date: Mon, 15 Aug 2016 00:09:49 +0000
Message-ID: <17267.c239708056@nixpkgs.nixlore.dev>
In-Reply-To: <17267@nixpkgs.nixlore.dev>
References: <17267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17267#issuecomment-239708056
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cool. So, I've done a little bit of digging and it looks like this is an upstream bug, though I'm not sure if it's coreutils' bug or bash's bug, or a bug of any software that uses both of them.  `exec -a` works by setting `argv[0]`, and with the single-binary option, coreutils depends on `argv[0]` to know what program it is. Other programs that don't use such tricks should be fine. For example,

```
[anders@gurney:~]
$ bash -c 'exec -a name sleep 1'
name: unknown program ‘name’
Try 'name --help' for more information.
[anders@gurney:~]
$ bash -c 'exec -a sleep sleep 1'
[anders@gurney:~]
$ bash -c 'exec -a echo sleep 1'
1
[anders@gurney:~]
$ bash -c 'exec -a name git --version'
git version 2.9.2
```
