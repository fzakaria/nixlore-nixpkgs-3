From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.mesa: init at 0.8.6
Date: Mon, 21 Oct 2019 15:06:23 +0000
Message-ID: <71244.r304633531@nixpkgs.nixlore.dev>
In-Reply-To: <71244@nixpkgs.nixlore.dev>
References: <71244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71244#pullrequestreview-304633531
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (python38Packages.pytest is broken on master)
diff LGTM
outputs LGTM
able to import from python interpreter

```
[2 built (4 failed), 8 copied (0.8 MiB), 0.7 MiB DL]
error: build of '/nix/store/2nni8zqp3cgyn0k12h856j7nalgl9f2w-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/71244
1 package failed to build:
python38Packages.mesa

1 package were build:
python37Packages.mesa
```
```
[nix-shell:/home/jon/.cache/nix-review/pr-71244-3]$ nix path-info -Sh ./results/python37Packages.mesa
/nix/store/rs9hnidl4zrakl1ka6kwbvdfgdaaxg2c-python3.7-mesa-0.8.6         403.0M
# mostly due to pandas closure
[nix-shell:/home/jon/.cache/nix-review/pr-71244-3]$ nix path-info -Sh ./result
/nix/store/aml9daqjz8c7z33k3j2sg12p622z50hd-python3.7-pandas-0.25.1      371.6M
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
