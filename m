From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/openssh: default to post-quantum key exchange and ECDSA host keys
Date: Mon, 28 Dec 2026 22:45:26 +0000
Message-ID: <602306.rc5079689430@nixpkgs.nixlore.dev>
In-Reply-To: <602306.rc5079655440@nixpkgs.nixlore.dev>
References: <602306@nixpkgs.nixlore.dev> <602306.rc5079655440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602306#discussion_r5079689430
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

Agreed with this, we should be prioritizing what upstream is preferring here.
