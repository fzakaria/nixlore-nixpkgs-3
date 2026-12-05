From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/_1password-gui: add 1Password Environments MCP server support
Date: Sat, 05 Dec 2026 04:17:21 +0000
Message-ID: <565408.rc4809005371@nixpkgs.nixlore.dev>
In-Reply-To: <565408.patch.c8411f0948a7@nixpkgs.nixlore.dev>
References: <565408@nixpkgs.nixlore.dev> <565408.patch.c8411f0948a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565408#discussion_r4809005371
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205041721.hS7Fbi1oDIw853dB_HMbxvG92Fok_E551W_rdgHw2P0@z>

> diff --git a/nixos/modules/programs/_1password-gui.nix b/nixos/modules/programs/_1password-gui.nix
> @@ -45,6 +49,19 @@ in
> [...]
> +    # SO_PEERCRED: the peer's effective GID must be the `onepassword-mcp`
> +    # group, which must be in the user range (GID >= 1000). Upstream's
> +    # install script creates this group and installs the binary as
> +    # root:onepassword-mcp mode 2755; neither happens in the Nix store, so
> +    # expose the binary through a setgid wrapper instead. The wrapper is
> +    # world-executable, mirroring upstream's mode 2755, so users do not need
> +    # to be group members. Disabling mcpServer.enable drops both the group and
> +    # the wrapper again.

suggestion: Could we trim this comment down to the constraint a reader can't get from the code? Most of it restates the PR description, and the GID >= 1000 requirement is already noted next to the ID in `ids.nix`.

```suggestion
    # 1password-mcp only accepts peers whose effective GID is the
    # onepassword-mcp group, so mirror upstream's setgid install with a wrapper.
```
