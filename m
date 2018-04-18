From: "nixy" <nixy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild switch --upgrade` over ssh may put system into an unusable state
Date: Wed, 18 Apr 2018 20:39:04 +0000
Message-ID: <39118.c382521706@nixpkgs.nixlore.dev>
In-Reply-To: <39118@nixpkgs.nixlore.dev>
References: <39118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39118#issuecomment-382521706
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since it tried to restart networking this upgrade probably won't be able to be done using `nixos-rebuild switch` over an SSH connection.

The `nixos-rebuild` command can also operate in `boot` and `test` modes which should help you work around this. If you do `nixos-rebuild boot --upgrade` then it won't switch into the new configuration till you reboot (where it would have to start up networking again anyways) and `nixos-rebuild test --upgrade` would immediately switch you into it without making it the boot default.

You may need to try rolling back and using the boot option to get back to a working state.
