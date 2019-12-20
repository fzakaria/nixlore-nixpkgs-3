From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add NixOS module: xidlehook
Date: Fri, 20 Dec 2019 21:11:36 +0000
Message-ID: <76063.rc360576367@nixpkgs.nixlore.dev>
In-Reply-To: <76063.rc360352666@nixpkgs.nixlore.dev>
References: <76063@nixpkgs.nixlore.dev> <76063.rc360352666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76063#discussion_r360576367
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xidlehook.nix b/nixos/modules/services/x11/xidlehook.nix
> @@ -0,0 +1,225 @@
> [...]
> +      };
> +    };
> +
> +    assertions = optionals cfg.enable (map (timer: {
> +      assertion = builtins.substring 0 1 timer.command == "/";
> +      message = "Please specify canonical paths for `services.xserver.xidlehook.timers` commands";
> +    }) cfg.timers) ++ (map (timer: {
> +      assertion = (timer.canceller or "") != "" -> builtins.substring 0 1 timer.command == "/";

> Shouldn't this be `timer.canceller`?

Yes!  Fixed.  Thanks!

> And this shouldn't be necessary if you set the type of `canceller` to `nullOr path`. Same for the other options, specifying the `path` type automatically ensures an initial `/`

It's not a path, though.  It's a command --  it's a path up to the first space, and then not.  In addition to being misleading as documentation, this would break if the path type later gained additional validation like checking path name component length (chars between /s)  or normalizations like replacing /./ with /
