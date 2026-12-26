From: "VykosMolt" <VykosMolt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/yazi: preserve user config discovery with empty settings
Date: Sat, 26 Dec 2026 11:42:27 +0000
Message-ID: <560190.c8092101605@nixpkgs.nixlore.dev>
In-Reply-To: <560190@nixpkgs.nixlore.dev>
References: <560190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560190#issuecomment-8092101605
X-GitHub-Login: VykosMolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works, it just never matters: `settings` declares `yazi`, `theme`, `keymap` and `vfs` as options with their own `default = { }`. So with nothing set, `cfg.settings` is

```nix
{ keymap = { }; theme = { }; vfs = { }; yazi = { }; }
```

and the package only skips `YAZI_CONFIG_HOME` when it gets exactly `{ }`.
