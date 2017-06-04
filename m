From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] displayManager, windowManager, desktopManager: use extensible option types
Date: Sun, 04 Jun 2017 07:30:50 +0000
Message-ID: <20271.c306023795@nixpkgs.nixlore.dev>
In-Reply-To: <20271@nixpkgs.nixlore.dev>
References: <20271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20271#issuecomment-306023795
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I admit I am not fond of the windowManagers.select and desktopManagers.select changes, as opposed to the displayManager.select option which expect a single result.

I do agree that it does not feel like the perfect solution, but still it is an improvement over the current `desktopManager.*.enable` and `desktopManager.default` combination that was requiring [extra](https://github.com/NixOS/nixpkgs/blob/ec418babad90029d23552eba2793019f066da2b3/nixos/modules/services/x11/desktop-managers/default.nix#L92-L104) [checks](https://github.com/NixOS/nixpkgs/blob/ec418babad90029d23552eba2793019f066da2b3/nixos/modules/services/x11/window-managers/default.nix#L59-L69) to verify the default desktop / window manager was enabled (and also [checks in other modules](https://github.com/NixOS/nixpkgs/blob/ec418babad90029d23552eba2793019f066da2b3/nixos/modules/services/x11/display-managers/sddm.nix#L194-L200)).

I am open to change this approach to any better solution.
