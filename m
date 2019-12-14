From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mumble: build with pulseaudio support on linux and add petabyteboy to maintainers
Date: Sat, 14 Dec 2019 17:41:31 +0000
Message-ID: <75358.c565737392@nixpkgs.nixlore.dev>
In-Reply-To: <75358@nixpkgs.nixlore.dev>
References: <75358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75358#issuecomment-565737392
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@petabyteboy small log excerpt from mumble_overlay failure:

```text
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/l4awgg974xkfpcrpf4g8fnjsap89wmp3-source
source root is source
@nix { "action": "setPhase", "phase": "installPhase" }
installing
ln: failed to create symbolic link './libmumble.so.1': File exists
```

It's been failing on Hydra since october. No idea what this second derivation is for. Maybe it isn't needed anymore?
