From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: fix missing audio
Date: Thu, 31 Oct 2019 13:04:52 +0000
Message-ID: <71851.c548364291@nixpkgs.nixlore.dev>
In-Reply-To: <71851@nixpkgs.nixlore.dev>
References: <71851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71851#issuecomment-548364291
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can approve that

```
handbrake = pkgs.handbrake.overrideAttrs (old: {
   patches = [(pkgs.fetchpatch {
     name = "set-ffmpeg-samplerate.patch";
     url = "https://patch-diff.githubusercontent.com/raw/HandBrake/HandBrake/pull/2126.patch";
     sha256 = "00lds9h27cvyr53qpvv8gbv01hfxdxd8gphxcwbwg8akqrvk9gbf";
   })];
});
```

fixes this for 19.09 too :-)
