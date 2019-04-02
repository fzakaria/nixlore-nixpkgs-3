From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyogg: 0.6.6a1 -> 0.6.9a1
Date: Tue, 02 Apr 2019 15:12:22 +0000
Message-ID: <58746.c479043164@nixpkgs.nixlore.dev>
In-Reply-To: <58746@nixpkgs.nixlore.dev>
References: <58746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58746#issuecomment-479043164
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a lot easier that that. Just use
```
patches = [
  (substituteAll {
    src = ./pyogg-paths.patch;
    flacLibPath = "${flac.out}/lib/libFLAC${stdenv.hostPlatform.extensions.sharedLibrary}";
    ...
  })
];
```
