From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing dependency in groff
Date: Tue, 27 Nov 2012 14:17:08 +0000
Message-ID: <106.c10759277@nixpkgs.nixlore.dev>
In-Reply-To: <106@nixpkgs.nixlore.dev>
References: <106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106#issuecomment-10759277
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@noahl, when you say that the builder "complained", do you mean that the build actually failed? Or did it just issue a warning? If at all possible, could you please provide a log of the exact build output? 

I'm asking because the build of `groff` should succeed without having makenfo installed. The source tarball contains pre-compiled info files:

```
groff-1.20.1/doc/groff.info-2
groff-1.20.1/doc/groff.info-1
groff-1.20.1/doc/groff.info
groff-1.20.1/doc/groff.info-3
```

When makeinfo isn't available, these files are just copied into place without being rebuilt. The build issuses a warning about this, but it will succeed anyway.
