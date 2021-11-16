From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg has two different implementations
Date: Tue, 16 Nov 2021 02:04:24 +0000
Message-ID: <15930.c969676134@nixpkgs.nixlore.dev>
In-Reply-To: <15930@nixpkgs.nixlore.dev>
References: <15930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15930#issuecomment-969676134
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, I was able to use just a single `ffmpeg` on my system by using an overlay like 
```
ffmpeg-full = super.ffmpeg-full.override {
  ffmpeg = super.ffmpeg_4;
  nonfreeLicensing = true;
  nvenc = true; # nvidia support
};
ffmpeg = super.ffmpeg-full.override {
  ffmpeg = super.ffmpeg_4;
  nonfreeLicensing = true;
  nvenc = true; # nvidia support
};
```

As of 21.05, this now causes an infinite recursion. Is there a workaround?
