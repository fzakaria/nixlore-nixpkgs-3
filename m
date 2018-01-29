From: "rimmington" <rimmington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Terminal broken under NixOS-17.09.2826.5141f28405e
Date: Mon, 29 Jan 2018 23:59:16 +0000
Message-ID: <34364.c361428893@nixpkgs.nixlore.dev>
In-Reply-To: <34364@nixpkgs.nixlore.dev>
References: <34364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34364#issuecomment-361428893
X-GitHub-Login: rimmington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've run into this with the current head of channels/17.09, ie. c2b668ee726, in a Vagrant box. I've done a bisect and it seems like the issue was introduced in 0186286433cccbf6faf288c22df03e63e46dd94d. Here's some Bash output while running on 0186286433cccbf6faf288c22df03e63e46dd94d:

```
[vagrant@nixbox:~]$ clear
'xterm-256color': unknown terminal type.
[vagrant@nixbox:~]$ ls /etc/terminfo
1  6  a~nix~case~hack~1  e~nix~case~hack~1  j                  m~nix~case~hack~1  p~nix~case~hack~1  t  x~nix~case~hack~1
2  7  b                  f                  k                  N                  Q                  u  z
3  8  c                  g                  L                  n~nix~case~hack~1  q~nix~case~hack~1  v
4  9  d                  h                  l~nix~case~hack~1  o                  r                  w
5  A  E                  i                  M                  P                  s                  X
[vagrant@nixbox:~]$ export TERM=vt100
[vagrant@nixbox:~]$ clear
# works now
```

@chisui I'm a bit confused as to why I ran into this but you didn't. I am using the Vagrant box `nixos/nixos-17.09-x86_64`, but I'd be surprised if there were different results between using a fresh image and upgrading from an older version of 17.09.
