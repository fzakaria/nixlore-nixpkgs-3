From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/minio: allow multiple data directories for erasure coding
Date: Sat, 13 Feb 2021 07:20:53 +0000
Message-ID: <67684.c778575998@nixpkgs.nixlore.dev>
In-Reply-To: <67684@nixpkgs.nixlore.dev>
References: <67684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67684#issuecomment-778575998
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works with the following configuration (rebased on the `master`):

https://gist.github.com/taku0/0ffd5caf9770cfdeda8674e4a58eb643

```
rm -f nixos.qcow2 && nixos-rebuild build-vm -I nixos-config=./configuration.nix -I nixpkgs=. && ./result/bin/run-nixos-vm
```

Please update `nixos/doc/manual/release-notes/rl-2105.xml` and change commit message to `nixos/minio: allow multiple data directories for erasure coding`.
