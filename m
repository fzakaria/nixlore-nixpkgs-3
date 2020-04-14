From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add terminus_font to installation isos' console.packages
Date: Tue, 14 Apr 2020 13:23:57 +0000
Message-ID: <84476.c613440152@nixpkgs.nixlore.dev>
In-Reply-To: <84476@nixpkgs.nixlore.dev>
References: <84476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84476#issuecomment-613440152
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe we already use Lat2-Terminus16 by default (8x16 terminus font). This just makes the higher-DPI versions available on the installation media.

I should probably mention that the terminus-font package uses a completely different naming scheme:
- Lat2-Terminus16 is called ter-116n
- Lat2-Terminus32 is called ter-132n
and so on.

The reason for doing this is pretty much only because of very-high-DPI screens like those found on MacBooks, because having to `nixos-rebuild` inside the image just to make the text readable is clearly not ideal.

This doesn't actually tell the user that the fonts are available. The login motd could be modified to tell the user that

```
Run `setfont ter-132n` for a higher-resolution font if the text is nearly unreadable.
```

or mention it in the manual.

**Edit:** https://github.com/NixOS/nixpkgs/blob/d696d9e2cba4ade26a4feb3ef8caba3be658fc67/nixos/modules/config/console.nix#L47
