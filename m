From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hover: init at 0.43.0
Date: Mon, 17 Feb 2020 02:37:03 +0000
Message-ID: <80075.c586793639@nixpkgs.nixlore.dev>
In-Reply-To: <80075@nixpkgs.nixlore.dev>
References: <80075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80075#issuecomment-586793639
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

docker is a big hammer, with a big runtime closure:

```
$ nix-build -A docker
/nix/store/bikmp0s9z7bkrpj7z0q0bmq124c7wdfc-docker-19.03.6
[18:33:25] jon@jon-desktop /home/jon/projects/nixpkgs (expect-post-patch)
$ nix path-info -Sh ./result
/nix/store/bikmp0s9z7bkrpj7z0q0bmq124c7wdfc-docker-19.03.6	 493.4M
```

generally go packages are less then 10 MBs
```
$ nix path-info -Sh ./result-bin
/nix/store/y6hsm0z6w0lpzkf5n46715n26jdawgzn-direnv-2.21.2-bin	   5.9M
```
