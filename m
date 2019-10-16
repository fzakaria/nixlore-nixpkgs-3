From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.onnx: init at version 1.6.0
Date: Wed, 16 Oct 2019 04:48:53 +0000
Message-ID: <71211.r302319755@nixpkgs.nixlore.dev>
In-Reply-To: <71211@nixpkgs.nixlore.dev>
References: <71211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71211#pullrequestreview-302319755
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM
leaf package

```
[4 built, 1 copied (0.2 MiB), 0.1 MiB DL]
https://github.com/NixOS/nixpkgs/pull/71202
2 package were build:
python27Packages.hcloud python37Packages.hcloud
```

only thing is that it seems to install some test utilties which I don't think are too important:
```
[nix-shell:/home/jon/.cache/nix-review/pr-71211]$ tree ./results/python27Packages.onnx/bin/
./results/python27Packages.onnx/bin/
├── backend-test-tools
├── check-model
└── check-node
```
you can remove these with:
```
  postInstall = ''
    rm -r $out/bin
  '';
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
