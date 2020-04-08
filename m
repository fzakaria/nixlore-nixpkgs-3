From: "ArdaXi" <ArdaXi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Wed, 08 Apr 2020 19:18:29 +0000
Message-ID: <82920.c611142807@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#issuecomment-611142807
X-GitHub-Login: ArdaXi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LutzCle That's because the standard behaviour in Nix for `types.lines` is to append multiple values if they're defined multiple times.

If you want to override this, you can do: `services.prosody.virtualHosts.<hostName>.extraConfig = lib.mkForce "<options here>"`.

The `mkForce` will ensure the value will be overridden, not merged.
