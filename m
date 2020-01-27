From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests: Port more tests
Date: Mon, 27 Jan 2020 09:30:38 +0000
Message-ID: <78556.rc371134671@nixpkgs.nixlore.dev>
In-Reply-To: <78556.rc371007120@nixpkgs.nixlore.dev>
References: <78556@nixpkgs.nixlore.dev> <78556.rc371007120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78556#discussion_r371134671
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

Buildbot still doesn't work for me:

```
gitrepo # [    9.939055] dhcpcd[750]: eth0: adding default route via fe80::2
gitrepo # [    9.947326] systemd[1]: git-daemon.service: Failed with result 'exit-code'.
gitrepo # [    9.948386] systemd[1]: Failed to start Git daemon for the test.
error: unit "git-daemon.service" reached state "failed"
cleaning up
killing gitrepo (pid 9)
(0.02 seconds)
builder for '/nix/store/4c4bbvxvq372vy17dn345jl9jjd1q9y4-vm-test-run-buildbot.drv' failed with exit code 1
error: build of '/nix/store/4c4bbvxvq372vy17dn345jl9jjd1q9y4-vm-test-run-buildbot.drv' failed

```
