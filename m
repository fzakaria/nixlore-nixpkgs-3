From: "bencef" <bencef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: alsa-lib looking for plugin .so in the wong derivation
Date: Tue, 17 Mar 2015 18:57:39 +0000
Message-ID: <6860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6860
X-GitHub-Login: bencef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get errors like:

> [AO_ALSA] alsa-lib: dlmisc.c:252:(snd1_dlobj_cache_get) Cannot open shared library /nix/store/608381h0c3ilqfdajrfn0f5gwlr58pmc-alsa-lib-1.0.28/lib/alsa-lib/libasound_module_pcm_jack.so

This shared object is provided by `alsa-plugins` derivation, not `alsa-libs`
i.e:

> /nix/store/xbnx8klb6jkadsl85sy9lhb6rmw4x7ar-alsa-plugins-1.0.28/lib/alsa-lib/libasound_module_pcm_jack.so

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6860
