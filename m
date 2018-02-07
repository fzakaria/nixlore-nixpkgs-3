From: "nightkr" <nightkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libinput-gestures: init at 2.32
Date: Wed, 07 Feb 2018 11:26:41 +0000
Message-ID: <34687.rc166589663@nixpkgs.nixlore.dev>
In-Reply-To: <34687.rc166567728@nixpkgs.nixlore.dev>
References: <34687@nixpkgs.nixlore.dev> <34687.rc166567728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34687#discussion_r166589663
X-GitHub-Login: nightkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/libinput-gestures/default.nix b/pkgs/tools/inputmethods/libinput-gestures/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +
> +  buildInputs = [ bash fakeroot makeWrapper ];
> +
> +  installPhase =
> +    ''
> +      mkdir -p $out
> +      fakeroot -- bash libinput-gestures-setup -d "$out" install

Yes, libinput-gestures-setup bails if it's not executed as root, see https://github.com/bulletmark/libinput-gestures/blob/f3c0e61f5b85073eee3ddfe0216f8dd040ddf64d/libinput-gestures-setup#L145-L148
