From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1: make extensible
Date: Fri, 18 Jan 2019 12:52:12 +0000
Message-ID: <49723.c455536109@nixpkgs.nixlore.dev>
In-Reply-To: <49723@nixpkgs.nixlore.dev>
References: <49723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49723#issuecomment-455536109
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternative, more generic solution in https://github.com/NixOS/nixpkgs/pull/54266:
```
$ code='with import ./. { overlays = [
    (self: super: {
        _merge_gst_all_1 = true;
        gst_all_1.gst-plugins-bad = super.gst_all_1.gst-plugins-bad.overrideAttrs (old: rec {
            buildInputs = old.buildInputs ++ [ self.rtmpdump ];
        });
    })
]; }'

$ nix-build -E "$code; arravis" # <-- will rebuild arravis with our overriden gst-plugins-bad
```
The `_merge_gst_all_1 = true;` can also be specified in Nixpkgs, so user overlays will treat `gst_all_1` as a mergeable attrset.
