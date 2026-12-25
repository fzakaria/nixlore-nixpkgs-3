From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omnircm: init at 1.1.1
Date: Fri, 25 Dec 2026 03:20:36 +0000
Message-ID: <607113.rc5052189304@nixpkgs.nixlore.dev>
In-Reply-To: <607113.patch.7a1ba65b4911@nixpkgs.nixlore.dev>
References: <607113@nixpkgs.nixlore.dev> <607113.patch.7a1ba65b4911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607113#discussion_r5052189304
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225032036.xHgDfOqTKtS28-LG_QxqwJqCgpXN9I_B8LK-GqypOSA@z>

> diff --git a/pkgs/by-name/om/omnircm/70-switch.rules b/pkgs/by-name/om/omnircm/70-switch.rules

Is this necessary? I see it installs one [here](https://github.com/DefenderOfHyrule/OmniRCM/blob/bd00465db7114260bf075a24a043d5244ce2dd0e/rcm/UdevInstaller.cs#L34), so I'd assume the installPhase handles it. We might need to patch that with `substituteInPlace`
