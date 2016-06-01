From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jwm: 1495 -> 1532
Date: Wed, 01 Jun 2016 10:08:33 +0000
Message-ID: <15882.c222949878@nixpkgs.nixlore.dev>
In-Reply-To: <15882@nixpkgs.nixlore.dev>
References: <15882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15882#issuecomment-222949878
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg In order to confirm that autogen.sh is executable, I have tested building the package with the following change in the nix expression:

``` nix
  preConfigure = "ls -l; echo \"-----------------------------\"; ./autogen.sh";
```

In the output there is the line:

```
-rwxr-xr-x 1 nixbld1 nixbld     70 May 27 01:18 autogen.sh
```

So definitely `autogen.sh` has read and execute permissions.
