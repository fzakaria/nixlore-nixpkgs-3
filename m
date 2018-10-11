From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Teleconsole
Date: Thu, 11 Oct 2018 06:02:12 +0000
Message-ID: <48108.c428831111@nixpkgs.nixlore.dev>
In-Reply-To: <48108@nixpkgs.nixlore.dev>
References: <48108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48108#issuecomment-428831111
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure on aarch64-linux has been reported [here](https://github.com/gravitational/teleport/issues/679) and [here](https://github.com/kr/pty/issues/27).



So you can mark it broken, so it doesn't get built on that platform, with this meta attribute
```
broken = stdenv.isAarch64;
```

Also add a comment with those issues in it.

I didn't read enough to tell if it's fixed in the most recent teleport version.
However if it is, this line should be removed when they vendor a newer version of teleport.
