From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests: Port more tests
Date: Sun, 26 Jan 2020 15:21:50 +0000
Message-ID: <78556.rc371007120@nixpkgs.nixlore.dev>
In-Reply-To: <78556.patch.afc3d258249c@nixpkgs.nixlore.dev>
References: <78556@nixpkgs.nixlore.dev> <78556.patch.afc3d258249c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78556#discussion_r371007120
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/buildbot.nix b/nixos/tests/buildbot.nix
> @@ -39,75 +36,75 @@ makeTest {
> [...]
> -      systemctl -l --no-pager status buildbot-worker && \
> -      systemctl stop buildbot-worker && \
> -      ls -la /home/bbworker/worker \
> -    "));
> +    with subtest("Repo is accessible via git daemon"):
> +        bbmaster.wait_for_unit("network-online.target")
> +        bbmaster.succeed("rm -rfv /tmp/fakerepo")
> +        bbmaster.succeed("git clone git://gitrepo/fakerepo /tmp/fakerepo")

This test fails for me with:

```
The following tests have failed:
 - Test "Repo is accessible via git daemon" failed with error: "command `git clone git://gitrepo/fakerepo /tmp/fakerepo` failed (exit code 128)"
```
