From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox 31 freezes when trying to open gmail.com
Date: Mon, 18 Aug 2014 06:02:08 +0000
Message-ID: <3652.c52455057@nixpkgs.nixlore.dev>
In-Reply-To: <3652@nixpkgs.nixlore.dev>
References: <3652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3652#issuecomment-52455057
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is due to
in `nixos/modules/services/x11/desktop-managers/xfce.nix`:

```
  # Necessary to get xfce4-mixer to find GST's ALSA plugin.
  export GST_PLUGIN_PATH=${config.system.path}/lib
```

I think just remove it is fine.
