From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustdesk-flutter: enable DRM capture on Linux, libdrmtap: init at 0.6.1
Date: Sun, 27 Dec 2026 03:46:02 +0000
Message-ID: <561724.c8111136463@nixpkgs.nixlore.dev>
In-Reply-To: <561724@nixpkgs.nixlore.dev>
References: <561724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561724#issuecomment-8111136463
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @JohnRTitor — could you take a look at this PR?

Thanks @telometto for the updates. The main changes look good now: they're split into two signed commits, `libdrmtap` 0.6.1 is a standalone package, and `rustdesk-flutter` follows upstream 1.5.4+ by enabling `drm`/`drm-wake` with the Nix store library path, wrapper environment, and install checks. `nixpkgs-review` passed on x86_64-linux, including `tests.version` and `tests.greeter`, and the PR description has been updated.

The part I'm unsure about is `plasmalogin.patch` and the related synthetic greeter test and README additions. As far as I can tell it isn't from an upstream RustDesk PR — upstream 1.5.5 still only recognizes `gdm` and `sddm` in `is_gdm_user`, so this is a downstream-only patch. Real Plasma Login access is also still marked untested in the PR description, with only the synthetic test covering it. I'm leaning toward keeping this PR focused on the upstream-default DRM changes and carrying Plasma Login support in a separate PR or local overlay/override for now, but I'm not certain whether splitting it out is worth the extra review cycle.

Would you be okay with splitting it out, or do you think it's small enough to keep here? Also, if the rest looks good to you, is there anything else you'd like to see before this is merged?
