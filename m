From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update hans to version 2.0.0 and harden the module
Date: Thu, 17 Dec 2026 15:50:11 +0000
Message-ID: <602901.rc4964898585@nixpkgs.nixlore.dev>
In-Reply-To: <602901.patch.a04d845b83bd@nixpkgs.nixlore.dev>
References: <602901@nixpkgs.nixlore.dev> <602901.patch.a04d845b83bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602901#discussion_r4964898585
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217155011.rQMvkqo8prpIurJztSUd5jY3SpGyY7N53r42CURYWLo@z>

> diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
> @@ -62,6 +62,14 @@
>    Existing configurations that set `settings.oidc` without `enable` must
>    now also set `settings.oidc.enable = true` to enable OIDC.
>  
> +- `hans` was updated to 2.0.0, a rewrite in Rust. The `services.hans` module changed with it:
> +  - `passwordFile` is now required, since Hans 2.0.0 needs a passphrase. The file is passed to the service as a systemd credential, so it only needs to be readable by root.

> so it only needs to be readable by root.

this does not sound like a USP. 
Since this is the manual maybe also refer to `services.hans.server.passwordFile` etc?
