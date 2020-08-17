From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] [RFC] Declarative wrappers
Date: Mon, 17 Aug 2020 15:26:37 +0000
Message-ID: <85103.rc471556923@nixpkgs.nixlore.dev>
In-Reply-To: <85103.rc471472318@nixpkgs.nixlore.dev>
References: <85103@nixpkgs.nixlore.dev> <85103.rc471472318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85103#discussion_r471556923
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/neowrap.nix b/pkgs/build-support/neowrap.nix
> @@ -0,0 +1,294 @@
> [...]
> +    /*** example value ***
> +    wrapOut ? {
> +      XDG_DATA_DIRS = "$out/share";
> +      PYTHONPATH = "$out/${pkgs.python3.sitePackages}";
> +    },
> +    */
> +    wrapOut ? {},
> +  }:

Definitely we need to have that ability and it shouldn't be that hard to implement. I still don't have an idea though as to how this interface should look like. I'll update this PR or the RFC once I'll think about something, suggestions are welcome.
