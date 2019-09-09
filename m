From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xterm: Replace by nixos/xsession
Date: Mon, 09 Sep 2019 21:45:04 +0000
Message-ID: <68371.c529679612@nixpkgs.nixlore.dev>
In-Reply-To: <68371@nixpkgs.nixlore.dev>
References: <68371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68371#issuecomment-529679612
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ##### An action is required
>
> Your session started with the `xsession` session type without a `~/.xsession` file.
>
> You will need to do one of the two following actions, depending.
>
> 1. You know what is an xsession file and want to use the xsession session type. Please add the xsession script at the expected location (`~/.xsession`) and log back in.
>
> 2. You don't know what is an xsession file and did not expect to see this message. $$$

And for `$$$`

When there are more sessions enabled: 

> At the login prompt, select another session type.

When only `xsession` is enabled: 

> Configure the desired `services.xserver.desktopManager` or `services.xserver.windowManager` in your configuration.nix and rebuild the system. You will be able to select the desired session type at the login prompt.

* * *

Does this sound feasible? I'm thinking though that this may be a bit abrupt to *only* show those messages without giving the ability to act on them within the session... which would only be possible if we launched a terminal for the user, in addition to the prompt. And now I'm thinking we may need to figure out the WM with the smallest closure and somehow shoe-horn it there and I'm not so sure about anything :/.
