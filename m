From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: allow iwd as Wi-Fi backend
Date: Sat, 14 Sep 2019 12:00:40 +0000
Message-ID: <68147.c531474081@nixpkgs.nixlore.dev>
In-Reply-To: <68147@nixpkgs.nixlore.dev>
References: <68147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68147#issuecomment-531474081
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What does `wifi.backend = null` do? Seems it means "don't manage wireless with NetworkManager" but then `delegateWireless` also checks that `unmanaged` isn't empty. What would happen with `cfg.wifi.backend = null; cfg.unmanaged = []; networking.wireless.enable = true;`?
