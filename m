From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsMusl.nix is not building
Date: Tue, 14 May 2019 18:57:55 +0000
Message-ID: <56106.c492365742@nixpkgs.nixlore.dev>
In-Reply-To: <56106@nixpkgs.nixlore.dev>
References: <56106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56106#issuecomment-492365742
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer @dtzWill Upgrading to `version = "0.3.9";` and **removing**

```nix
buildInputs = lib.optional stdenv.hostPlatform.isMusl libexecinfo;
```

fixes the build.
