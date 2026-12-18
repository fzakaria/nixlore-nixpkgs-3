From: "toastedcrumpets" <toastedcrumpets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: fall back to coreutils on wg-quick
Date: Fri, 18 Dec 2026 13:23:25 +0000
Message-ID: <602557.c7841648411@nixpkgs.nixlore.dev>
In-Reply-To: <602557@nixpkgs.nixlore.dev>
References: <602557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602557#issuecomment-7841648411
X-GitHub-Login: toastedcrumpets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just echoing this as an issue on my system with unifi-endpoint.

My temporary overlay to fix this issue is this:
```
  nixpkgs.overlays = [
    (final: prev: {
      wireguard-tools = prev.wireguard-tools.overrideAttrs (old: {
        postFixup = (old.postFixup or "") + ''
          wrapProgram "$out/bin/wg-quick" \
            --suffix PATH : ${final.lib.makeBinPath [ final.coreutils ]}
        '';
      });
    })
  ];
```
Looking forward to seeing this merged, thanks!
