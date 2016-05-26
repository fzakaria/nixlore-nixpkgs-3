From: "polendri" <polendri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: Update to 0.13.2. Update legacy version to 0.12.25
Date: Thu, 26 May 2016 14:51:08 +0000
Message-ID: <15674.c221893961@nixpkgs.nixlore.dev>
In-Reply-To: <15674@nixpkgs.nixlore.dev>
References: <15674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15674#issuecomment-221893961
X-GitHub-Login: polendri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made some progress. On March 5th Syncthing switched to using the Go vendoring feature for dependency management (see https://github.com/syncthing/syncthing/commit/65aaa607ab40519369fe9cc69ad96bf25da0c04f), which is on by default in 1.6 but by flag only in 1.5. We're still specifying its dependencies manually in go-packages.nix, so we're bound to end up with all sorts of incompatibilities.

Try replacing the buildInputs line in the syncthing definition with this one:

```
preBuild = ''
  export GO15VENDOREXPERIMENT=1
'';
```

This seems to solve everything for me, except that I'm getting the following errors now:

```
go/src/github.com/syncthing/syncthing/cmd/syncthing/gui.go:143: undefined: auto.Assets
go/src/github.com/syncthing/syncthing/cmd/syncthing/gui.go:304: undefined: auto.Assets
```

I had a look in that file and auto is a package defined in syncthing/syncthing and it's being properly imported into that source file, so I have no idea why it's showing up undefined. Still hoping a go-aware person can swoop in and help out.
