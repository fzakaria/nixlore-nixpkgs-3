From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: Fix #30902
Date: Mon, 12 Feb 2018 17:56:04 +0000
Message-ID: <34444.c365006044@nixpkgs.nixlore.dev>
In-Reply-To: <34444@nixpkgs.nixlore.dev>
References: <34444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34444#issuecomment-365006044
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 can you reproduce any of those failures? Generally (most/all?) are due to building the cross-cc, but that seems to build fine for me in various configurations.
This job includes cross-cc and is marked as failing but builds for me on master:
```
$ nix build -f pkgs/top-level/release-cross.nix rpi.busybox
```

Maybe builders were having a bad day? Or did you do something to fix things since those evals?
