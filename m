From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update hans to version 2.0.0 and harden the module
Date: Thu, 17 Dec 2026 15:53:02 +0000
Message-ID: <602901.rc4964941843@nixpkgs.nixlore.dev>
In-Reply-To: <602901.patch.fa601926d53e@nixpkgs.nixlore.dev>
References: <602901@nixpkgs.nixlore.dev> <602901.patch.fa601926d53e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602901#discussion_r4964941843
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217155302.H--MiIUFqUnQGz7n0WiZGZmsC0AWHGyjuQLLjDX5Xc0@z>

> diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
> @@ -62,6 +62,14 @@
>    Existing configurations that set `settings.oidc` without `enable` must
>    now also set `settings.oidc.enable = true` to enable OIDC.
>  
> +- `hans` was updated to 2.0.0, a rewrite in Rust. The `services.hans` module changed with it:
> +  - `passwordFile` is now required, since Hans 2.0.0 needs a passphrase. The file is passed to the service as a systemd credential, so it only needs to be readable by root.
> +  - The services run as the dynamic user `hans-service` with only `CAP_NET_RAW` and `CAP_NET_ADMIN`, instead of starting as root and switching to the `hans` user.

> instead of starting as root and switching to the `hans` user.

same as above, maybe remove this part?
