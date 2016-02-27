From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SLiMlock needs suid
Date: Sat, 27 Feb 2016 22:11:55 +0000
Message-ID: <2954.c189738283@nixpkgs.nixlore.dev>
In-Reply-To: <2954@nixpkgs.nixlore.dev>
References: <2954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2954#issuecomment-189738283
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, further investigation has shown that nixpkgs strips the setuid bit.

Try inserting the following in the derivation:

``` nix
  postInstall = ''
    chmod 644 $out/bin/slock
    ls -l $out/bin/slock
    chmod u+s $out/bin/slock
    ls -l $out/bin/slock
  '';
```

It willl output the right permissions when it builds, but afterwards it’s:

```
-r--r--r-- 1 root root 13304 Jan  1  1970 result/bin/slock
```
