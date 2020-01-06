From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: pms: init at 0.42
Date: Mon, 06 Jan 2020 13:18:35 +0000
Message-ID: <76188.c571134806@nixpkgs.nixlore.dev>
In-Reply-To: <76188@nixpkgs.nixlore.dev>
References: <76188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76188#issuecomment-571134806
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd suggest you:
1. clone the upstream repository
2. checkout the required version(`0.42`)
3. run `go mod download` in the repository
4. check in all modified/created files (most probably only created `go.sum`)
5. create a patch containing all changes - e.g. `git show > go-modules.patch` on Linux - note that example may lack newline at the end of file
6. move the patch from `5.` to directory containing this package
7. change `buildGoPackage` to `buildGoModule`
8. remove `goDeps` and `goPackagePath`
9. add `patches` attr containing the filename of patch from `5.` For example:
```nix
{
	# other attrs ...
	patches = [
		go-modules.patch
	];
}
```

> Preferrably file a PR upstream with changes from 5., most importantly containing `go.sum`
