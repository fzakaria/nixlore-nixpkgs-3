From: "dermetfan" <dermetfan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add `sound.volumeStep` config option
Date: Wed, 07 Dec 2016 14:31:41 +0000
Message-ID: <20020.c265461518@nixpkgs.nixlore.dev>
In-Reply-To: <20020@nixpkgs.nixlore.dev>
References: <20020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20020#issuecomment-265461518
X-GitHub-Login: dermetfan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about this example `configuration.nix` then? For backwards compatibility, let's make `sound.enableMediaKeys` an alias to `sound.alsa.mediaKeys.enable`.

```nix
sound.alsa.mediaKeys = {
  enable = true;
  volumeStep = "1";
};
```

Also, I would note the incompatibility between PulseAudio and `sound.alsa.mediaKeys.enable` in the documentation of `hardware.pulseaudio.enable` so other's don't run into the problem I described in https://github.com/NixOS/nixpkgs/pull/20020#issuecomment-257336236.
