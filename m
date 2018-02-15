From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] syncthing: Add discovery/relay servers, improve build
Date: Thu, 15 Feb 2018 07:45:03 +0000
Message-ID: <34831.c365848280@nixpkgs.nixlore.dev>
In-Reply-To: <34831@nixpkgs.nixlore.dev>
References: <34831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34831#issuecomment-365848280
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> current username and host name, so I've added a commit to override those to both be nix.

Nicely spotted!

I had a look at everything in its entirety and noticed that for every derivation, you essentially call what is:

```
install -Dm755 ${target} $out/bin/${target}
```

So that can be standardized in the ```common``` function and the 2 derivations that do more can instead pass in a ```postInstall``` for the other bits. That would rip out a few lines and reduce duplication.
