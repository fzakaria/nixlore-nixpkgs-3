From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/_1password-gui: add 1Password Environments MCP server support
Date: Mon, 21 Sep 2026 18:10:13 +0000
Message-ID: <565408.rc4065029771@nixpkgs.nixlore.dev>
In-Reply-To: <565408.patch.c8411f0948a7@nixpkgs.nixlore.dev>
References: <565408@nixpkgs.nixlore.dev> <565408.patch.c8411f0948a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565408#discussion_r4065029771
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260921181013.8cYMso6UmUSYEM88ODk1vVs_278rMVXU8F9IV5RQscw@z>

> diff --git a/nixos/modules/programs/_1password-gui.nix b/nixos/modules/programs/_1password-gui.nix
> @@ -54,6 +64,14 @@ in
>          setuid = false;
>          setgid = true;
>        };
> +      "1password-mcp" = {
> +        source = "${cfg.package}/share/1password/1password-mcp";

issue (blocking): This binary still has its upstream ELF interpreter and no RPATH, so the wrapper cannot start it on NixOS without loader compatibility support.

```diff
--- a/pkgs/by-name/_1/_1password-gui/linux.nix
+++ b/pkgs/by-name/_1/_1password-gui/linux.nix
@@ -128,2 +128,2 @@
-      patchelf --set-interpreter $interp $out/share/1password/{1password,1Password-BrowserSupport,1Password-LastPass-Exporter,op-ssh-sign}
-      patchelf --set-rpath ${rpath}:$out/share/1password $out/share/1password/{1password,1Password-BrowserSupport,1Password-LastPass-Exporter,op-ssh-sign}
+      patchelf --set-interpreter $interp $out/share/1password/{1password,1Password-BrowserSupport,1Password-LastPass-Exporter,op-ssh-sign,1password-mcp}
+      patchelf --set-rpath ${rpath}:$out/share/1password $out/share/1password/{1password,1Password-BrowserSupport,1Password-LastPass-Exporter,op-ssh-sign,1password-mcp}
```

Checked on x86_64-linux, the original fails to execute but patching the interpreter and RPATH lets MCP initialization and `tools/list` succeed, then exit 0.
