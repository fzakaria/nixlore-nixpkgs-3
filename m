From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/openssh: default to post-quantum key exchange and ECDSA host keys
Date: Mon, 28 Dec 2026 22:40:59 +0000
Message-ID: <602306.rc5079655440@nixpkgs.nixlore.dev>
In-Reply-To: <602306.patch.462313b74c80@nixpkgs.nixlore.dev>
References: <602306@nixpkgs.nixlore.dev> <602306.patch.462313b74c80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602306#discussion_r5079655440
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228224059.qlNkgI1S2aOJHCFcnhUrMpofx2RsR9zefJ-FvXrwB7w@z>

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -376,18 +376,14 @@ in
> [...]
>            {
>              type = "mldsa44-ed25519";
>              path = "/etc/ssh/ssh_host_mldsa44_ed25519_key";
>            }
>            {
>              type = "ecdsa";
> -            bits = 384;
> -            path = "/etc/ssh/ssh_host_ecdsa_nistp384_key";

https://github.com/NixOS/nixpkgs/pull/598101 just added ecdsa-sha2-nistp384 to raise this classical margin, aligned with upstream OpenSSH, which has made P-384 its default key algorithm in 10.7.

The commit message says:

> the fallback order for post-quantum capable deployments is the CNSA suite: ECDSA P-521, ECDSA P-384, RSA 4096 and RSA 3072

I'm not sure if we're targetting CNSA compliance, but even if we are, [CNSA 1.0 and CNSA 2.0 do not permit ECDSA P-521](https://en.wikipedia.org/wiki/Commercial_National_Security_Algorithm_Suite).

P-521 is rarely used in practice, slower, and less battle-tested, for little practical benefit over P-384. That is why the industry has picked P-384 as a stop-gap until PQC algorithms have broader support.

I'd prefer dropping P-521 completely; at the very least, it shouldn't replace P-384.
