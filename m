From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vcvrack: init at 0.5.1
Date: Fri, 29 Dec 2017 04:02:44 +0000
Message-ID: <33132.rc159023461@nixpkgs.nixlore.dev>
In-Reply-To: <33132.patch.7794ef2dba64@nixpkgs.nixlore.dev>
References: <33132@nixpkgs.nixlore.dev> <33132.patch.7794ef2dba64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33132#discussion_r159023461
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/vcvrack/default.nix b/pkgs/applications/audio/vcvrack/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +    # patch to work with xmonad
> +    # from https://github.com/sorki/Rack/commit/e1a81a44e400c23b5239d941e9cc4943009ea714
> +    ./window.patch
> +  ];
> +
> +  postPatch = ''
> +    # patch RtAudio include
> +    sed src/core/AudioInterface.cpp -i -e "s@RtAudio.h@rtaudio/RtAudio.h@"

Use `substituteInPlace` instead:

```
substituteInPlace src/core/AudioInterface.cpp --replace RtAudio.h rtaudio/RtAudio.h
```
