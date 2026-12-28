From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/openssh: default to post-quantum key exchange and ECDSA host keys
Date: Mon, 28 Dec 2026 22:53:29 +0000
Message-ID: <602306.rc5079748803@nixpkgs.nixlore.dev>
In-Reply-To: <602306.rc5079655440@nixpkgs.nixlore.dev>
References: <602306@nixpkgs.nixlore.dev> <602306.rc5079655440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602306#discussion_r5079748803
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

My set of requested changes given previous PRs:

- Don't generate a P-521 key. #598101 already generates an ecdsa-sha2-nistp384 key, which should be sufficient.
- Drop the mldsa44-ed25519 host key and switch to mldsa87-p384.
- Drop the ed25519 host key.
- The "best practices are: use -t ecdsa -b 521" should be amended to account for the new preferences of upstream OpenSSH, which generates P-384 keys by default without specifying any other options.
- All examples involving key generation in module options should use mldsa87-p384 and ecdsa-sha2-nistp384.

I'm probably missing some things, but this was the result of mulling over what the new set of algorithms should be 😄
