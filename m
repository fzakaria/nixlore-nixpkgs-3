From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gst-plugins-bad: consider disabling zbar by default
Date: Thu, 09 Apr 2020 20:25:20 +0000
Message-ID: <84845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84845
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While packaging a gtk application depending on gst-plugins-bad (it needs the hls decoder), I discovered that gst-plugins-bad by default pulls in qtbase and qtx11extras because of the default dependency on zbar.
This unnecessarily increases the dependency size for gtk applications hugely. gstreamer is a media framework used accross different UI toolkits, so IMHO it should depend on UI toolkit specific stuff as little as possible.
I could just disable zbar support for my build, but honestly I assume that *not* needing zbar support is the default case rather then the other way around.

Alternatively, the zbar expression could be refactored a bit: Enabling video support pulls in *both* qt and gtk3, as it build widgets for both of them. It might be possible to split these 2 widgets up. But then we'd need to somehow pass through gstreamer what toolkit we actually need now.

What do you think of that?

/cc-ing maintainers:
@matthewbauer for gst-plugins-bad
@delroth @7c6f434c for zbar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84845
