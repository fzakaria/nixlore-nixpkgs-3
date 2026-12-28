From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/openssh: default to post-quantum key exchange and ECDSA host keys
Date: Mon, 28 Dec 2026 23:08:29 +0000
Message-ID: <602306.rc5079859185@nixpkgs.nixlore.dev>
In-Reply-To: <602306.rc5079655440@nixpkgs.nixlore.dev>
References: <602306@nixpkgs.nixlore.dev> <602306.rc5079655440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602306#discussion_r5079859185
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

Also, for backporting, agreed here:

> I think it's worth considering to backport the restriction of Kex algorithms to 26.11 actually, that'd address the most prominent concern of harvest-now-decrypt-later. Whereas the host-key change is likely to have too much fallout given it's a relatively common practice to encrypt machine secrets against the hostkey.

We should probably do the truly breaking "dropping ed25519" and the less breaking "better host keys" and "better kex algorithms" in separate commits so we can cherry pick the pieces that will be non-breaking.

That being said, we also changed the default ACME key type here and then backported to 26.11: https://github.com/NixOS/nixpkgs/pull/597441

Regardless I think these should be separate commits so we have the option.
