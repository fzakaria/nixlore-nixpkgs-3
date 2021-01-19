From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: audio-recorder: Gstreamer-plugins not available
Date: Tue, 19 Jan 2021 12:06:07 +0000
Message-ID: <64456.c762800074@nixpkgs.nixlore.dev>
In-Reply-To: <64456@nixpkgs.nixlore.dev>
References: <64456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64456#issuecomment-762800074
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

similar to https://github.com/NixOS/nixpkgs/pull/94067 and https://github.com/NixOS/nixpkgs/issues/31155 etc

workaround

```sh
export GST_PLUGIN_PATH=$(echo /nix/store/*-gstreamer-*/lib /nix/store/*-gst-plugins-*/lib | tr ' ' ':')
```

should be fixed by adding this to `pkgs/top-level/all-packages.nix`
```nix
{
  audio-recorder = callPackage ../applications/INSERT/PATH/TO/audio-recorder.nix {
    inherit (gst_all_1) gstreamer gst-plugins-base;
  };
}
```

not sure if this will handle optional dependencies on

* gst_all_1.gst-plugins-good 
* gst_all_1.gst-plugins-bad 
* gst_all_1.gst-plugins-ugly
