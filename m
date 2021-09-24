From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome.tracker-miners: GStreamer extractor doesn't work
Date: Fri, 24 Sep 2021 00:22:32 +0000
Message-ID: <39545.c926255630@nixpkgs.nixlore.dev>
In-Reply-To: <39545@nixpkgs.nixlore.dev>
References: <39545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39545#issuecomment-926255630
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like, based on the symptoms, this might be affecting me, though I'm not totally sure. If I drop an MP3 into ~/Music, it appears in Gnome Music just fine, but none of the FLACs in that directory show up at all.

In `tracker3 export -b org.freedesktop.Tracker3.Miner.Files`, the only thing recognised as `rdf:type <http://tracker.api.gnome.org/ontology/v3/nfo#Audio>` is that MP3.

I tried adding this to `nixpkgs.overlays`:
```nix
    (self: super: {
      gnome = super.gnome.overrideScope' (self': super': {
        tracker-miners = super'.tracker-miners.overrideAttrs (old: {
          buildInputs = (old.buildInputs or []) ++ [
            super.gst_all_1.gst-plugins-good
          ];
        });
      });
    })
```
and it definitely built something from source, but it doesn't appear to have achieved anything, even after a `systemctl --user stop tracker-miner-fs-3.service && rm -r ~/.cache/tracker3 && systemctl --user start tracker-miner-fs-3.service`.

I'm on NixOS 21.05.3065.b3083bc6933 (Okapi).
