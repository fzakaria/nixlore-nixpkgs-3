From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libytnef: 1.9.2 -> 1.9.3
Date: Sat, 11 Aug 2018 00:36:58 +0000
Message-ID: <44662.c412238051@nixpkgs.nixlore.dev>
In-Reply-To: <44662@nixpkgs.nixlore.dev>
References: <44662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44662#issuecomment-412238051
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[A bunch of CVEs were fixed in the update](https://github.com/Yeraze/ytnef/releases/tag/v1.9.3)

```
CVE-2017-9470
CVE-2017-9471
CVE-2017-9474
CVE-2017-9058
CVE-2017-12142
CVE-2017-12141
CVE-2017-12144
```

Using `nox` to find dependents, I built those:

```
 $ env -i nix-build -A libytnef -A claws-mail
```

Everything built locally, claws started, but have no way to test the functionality of this library.

* * *

@GrahamcOfBorg build claws-mail

Let's have confirmation that dependents all build correctly before merging this.
