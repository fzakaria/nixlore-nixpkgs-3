From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dockerTools: fix export
Date: Sat, 08 May 2021 11:52:32 +0000
Message-ID: <80068.c835324157@nixpkgs.nixlore.dev>
In-Reply-To: <80068@nixpkgs.nixlore.dev>
References: <80068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80068#issuecomment-835324157
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please add a test in https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/docker-tools.nix so this won't break again in the future.

I've added an example (exportBash) that exercises the function, but adding a test along the lines of
```
docker.succeed("tar -tf ${examples.exportBash} > /dev/null")
```
fails with 
```
would reformat /nix/store/2frmry0c8ni7bmza4kjika3ry4k12hwk-nixos-test-driver-docker-tools/test-script
Oh no! 💥 💔 💥
1 file would be reformatted.
```
and I have no idea why. Any tips?
