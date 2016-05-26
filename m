From: "polendri" <polendri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: Update to 0.13.2. Update legacy version to 0.12.25
Date: Thu, 26 May 2016 15:51:46 +0000
Message-ID: <15674.c221912484@nixpkgs.nixlore.dev>
In-Reply-To: <15674@nixpkgs.nixlore.dev>
References: <15674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15674#issuecomment-221912484
X-GitHub-Login: polendri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Holy shit, I got it to build. I had to add this abomination to my preBuild section I mentioned earlier:

```
preBuild = ''
  export GO15VENDOREXPERIMENT=1
  go run go/src/github.com/syncthing/syncthing/script/genassets.go go/src/github.com/syncthing/syncthing/gui > go/src/github.com/syncthing/syncthing/lib/auto/gui.files.go
'';
```

Surely there's a variable somewhere which stores that "go/src/github.com/syncthing/syncthing" path which could be used instead. Anyway, this runs the script which generates the gui.files.go source file.

Seems like a deeper problem though, in that we're not using the build.sh or build.go script that syncthing provides for building their application. Can't we just call that directly to save having to track any changes they make to how they build? I imagine we could do that by defining syncthing as a regular nix package as opposed to a goPackage?
