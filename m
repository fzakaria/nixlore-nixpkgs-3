From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: supplicant service fails to start on resume from suspend
Date: Wed, 28 Sep 2016 18:02:58 +0000
Message-ID: <19029.c250248088@nixpkgs.nixlore.dev>
In-Reply-To: <19029@nixpkgs.nixlore.dev>
References: <19029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19029#issuecomment-250248088
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrote supplicant.nix module because I need a per-device supplicant. You still find the line "FIXME: start a separate wpa_supplicant instance per interface." in the wpa_supplicant.nix module. I didn't touch the wpa_supplicant.nix module because I didn't want to force everyone to update their configuration.nix as the change was not backwards compatible.

As if one module should be removed, I think a per-device supplicant is a desirable feature. But it seems that supplicant.nix isn't used by too many people until now so that it might need some more testing and bug-fixing first before we deprecate the wpa_supplicant.nix module?
