From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mopidy-youtube can't find opus codec
Date: Mon, 20 Nov 2017 18:47:16 +0000
Message-ID: <31870.c345790150@nixpkgs.nixlore.dev>
In-Reply-To: <31870@nixpkgs.nixlore.dev>
References: <31870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31870#issuecomment-345790150
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was thinking maybe mopidy-youtube can't find `gst-stream-error-quark` (which is included in `gst-plugins-bad`, or more specifically, it needs version 1.0, thus `gst_all_1.gst-plugins-bad`) because the mopidy-youtube package doesn't specify `gst_all_1.gst-plugins-bad` as buildInput. It only uses this:

```nix
pythonPackages.buildPythonApplication rec {
  # ...
  propagatedBuildInputs = with pythonPackages; [ mopidy pafy ];
  # ...
}
```

I was thinking that maybe we have to specify `gst_all_1.gst-plugins-bad` explicitely as buildInput. That's why I tried the following snippet in my system declaration without success:

```nix
{
  nixpkgs = {
    overlays = [ (self: super: {
      mopidy-youtube = super.mopidy-youtube.overrideAttrs (oldAttrs: rec {
        buildInputs = super.mopidy-youtube.buildInputs
          ++ [ super.gst_all_1.gst-plugins-bad ];
      });
    })];
  };
}
```
