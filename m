From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/openssh: default to post-quantum key exchange and ECDSA host keys
Date: Mon, 28 Dec 2026 23:14:06 +0000
Message-ID: <602306.rc5079898113@nixpkgs.nixlore.dev>
In-Reply-To: <602306.rc5079814784@nixpkgs.nixlore.dev>
References: <602306@nixpkgs.nixlore.dev> <602306.rc5079814784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602306#discussion_r5079898113
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -599,9 +596,6 @@ in
>                        "mlkem768x25519-sha256"
>                        "sntrup761x25519-sha512"
>                        "sntrup761x25519-sha512@openssh.com"
> -                      "curve25519-sha256"
> -                      "curve25519-sha256@libssh.org"
> -                      "diffie-hellman-group-exchange-sha256"

+1 to this idea, maybe we should take this opportunity to just align with upstream in general since they are reworking their preferences themselves.
