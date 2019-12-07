From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reviewdog: 0.9.12 -> 0.9.14
Date: Sat, 07 Dec 2019 18:59:37 +0000
Message-ID: <74798.c562877361@nixpkgs.nixlore.dev>
In-Reply-To: <74798@nixpkgs.nixlore.dev>
References: <74798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74798#issuecomment-562877361
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

getting this error on reviewing:
```
$ nix build --no-link --keep-going --max-jobs 4 --option build-use-sandbox true -f /home/lass/.cache/nix-review/pr-74798/build.nix
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
builder for '/nix/store/6jkjxbcpk97lvvlv673fcacbkzmh32bm-reviewdog-0.9.14.drv' failed with exit code 1; last 10 log lines:
  go: downloading github.com/xanzy/go-gitlab v0.22.1
  go: downloading golang.org/x/net v0.0.0-20191126235420-ef20fe5d7933
  go: extracting github.com/reviewdog/errorformat v0.0.0-20191201164258-85eb1c3cc6e3
  go: extracting github.com/xanzy/go-gitlab v0.22.1
  go: downloading github.com/google/go-github/v28 v28.1.1
  go: downloading github.com/mattn/go-shellwords v1.0.6
  go: extracting github.com/mattn/go-shellwords v1.0.6
  go: extracting github.com/google/go-github/v28 v28.1.1
  go: downloading golang.org/x/sync v0.0.0-20190911185100-cd5d95a43a6e
  verifying golang.org/x/net@v0.0.0-20191126235420-ef20fe5d7933: golang.org/x/net@v0.0.0-20191126235420-ef20fe5d7933: Get https://sum.golang.org/lookup/golang.org/x/net@v0.0.0-20191126235420-ef20fe5d7933: dial tcp: lookup sum.golang.org on [::1]:53: read udp [::1]:34913->[::1]:53: read: connection refused
cannot build derivation '/nix/store/mz3xdijsvcj9z24d06l4vf1px17admww-env.drv': 1 dependencies couldn't be built
[2 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/mz3xdijsvcj9z24d06l4vf1px17admww-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/74798
1 package failed to build:
reviewdog
```
