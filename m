From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing OpenJDK pulls in X11 libraries even on servers
Date: Sat, 23 Jun 2018 21:02:36 +0000
Message-ID: <14345.c399710485@nixpkgs.nixlore.dev>
In-Reply-To: <14345@nixpkgs.nixlore.dev>
References: <14345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14345#issuecomment-399710485
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

triage: I can reproduce this still:

```
 ~> nix-store -q --tree /nix/store/i1b9s1fxb4v339q4dprjdb3rl1wlsfji-openjdk-8u172b11 | grep -i x11
+---/nix/store/adljsy5qhiv543iaivkn0qrryiwjmnff-libX11-1.6.5
```

Is there a sensible way to solve this?
