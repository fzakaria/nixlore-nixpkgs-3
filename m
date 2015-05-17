From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PulseAudio support in ALSA by default
Date: Sun, 17 May 2015 05:55:58 +0000
Message-ID: <7867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7867
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realised that I don’t have sound in packages installed with Nix which are built without explicit PulseAudio support. The problem is that `alsaLib` that they use doesn’t know anything about my system ALSA config that tells it to use PulseAudio. Furthermore, even if it knew, it woudn’t be able to load the PulseAudio module, because it knows nothing about `alsaPlugins`.

I don’t see any easy way out of this situation (except for switching to NixOS, of course), so here is the proposal: ship PulseAudio support in `alsaLib` by default, including the plugin and configuration that uses PulseAudio when it is available. It won’t break anything, since if there is no PulseAudio, the extra config will just do nothing. If there are space constraints, this behaviour can be optional (e.g. enabled by default, disabled for minimal builds).

CC maintainers: @MarcWeber @lovek323 @wkennington

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7867
