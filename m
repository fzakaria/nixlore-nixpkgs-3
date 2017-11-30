From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keep Bitwig1 version as well
Date: Thu, 30 Nov 2017 19:07:24 +0000
Message-ID: <32206.c348288732@nixpkgs.nixlore.dev>
In-Reply-To: <32206@nixpkgs.nixlore.dev>
References: <32206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32206#issuecomment-348288732
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See 579219db498b9d3a01d7f62ccd1005ba96803e04. I think we shouldn't distribute paid updates for proprietary software under the same attribute without a way to opt out (other than rollback), this heavily breaks reverse compatibility.

I think that `bitwig-studio` should point to the latest version, with `bitwig-studio1` and `bitwig-studio2` pointing to specific major versions.

Derivation for 2.x branch may override 1.x, since it has same dependencies and layout, the only difference is additional dependency on `ffmpeg`:

```
{ stdenv, fetchurl, bitwig-studio1, ffmpeg }:

bitwig-studio1.overrideAttrs (super: rec {
  name = "bitwig-studio-${version}";
  version = "2.1.3";

  src = fetchurl {
    /* ... */
  };

  buildInputs = super.buildInputs ++ [ ffmpeg ];

  binPath = stdenv.lib.makeBinPath [
    ffmpeg xdg_utils zenity
  ];
})
```
