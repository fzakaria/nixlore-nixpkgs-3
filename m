From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Mptcp tools
Date: Wed, 26 Jun 2019 11:35:26 +0000
Message-ID: <62981.c505837137@nixpkgs.nixlore.dev>
In-Reply-To: <62981@nixpkgs.nixlore.dev>
References: <62981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62981#issuecomment-505837137
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CI errors are strange, but not as much as the build errors I get on 127df2799ba you just force pushed.

```
nix-build -A iproute_mptcp
these derivations will be built:
  /nix/store/8ckmbsbarvl3y24bckbn1l6ky7qhi6fb-source.drv
  /nix/store/lvm5dh9mn02ndyz6iy57gjfl616f5yw1-iproute_mptcp-0.95.drv
building '/nix/store/8ckmbsbarvl3y24bckbn1l6ky7qhi6fb-source.drv'...

trying https://github.com/multipath-tcp/iproute-mptcp/archive/mptcp_v0.95.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   140    0   140    0     0    642      0 --:--:-- --:--:-- --:--:--   642
100  947k  100  947k    0     0   725k      0  0:00:01  0:00:01 --:--:-- 1053k
unpacking source archive /build/mptcp_v0.95.tar.gz
hash mismatch in fixed-output derivation '/nix/store/j8lrhrhnryw0afvffk99h4rij9ca6ydq-source':
  wanted: sha256:070891hfi9z5y4v28gwnyy934ynnanmbi4mh4cx4zhq2azbhbnzc
  got:    sha256:07fihvwlaj0ng8s8sxqhd0a9h1narcnp4ibk88km9cpsd32xv4q3
cannot build derivation '/nix/store/lvm5dh9mn02ndyz6iy57gjfl616f5yw1-iproute_mptcp-0.95.drv': 1 dependencies couldn't be built
error: build of '/nix/store/lvm5dh9mn02ndyz6iy57gjfl616f5yw1-iproute_mptcp-0.95.drv' failed
```
