From: "cyraxjoe" <cyraxjoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dockd: add new service
Date: Mon, 19 Nov 2018 20:28:30 +0000
Message-ID: <49734.rc234770398@nixpkgs.nixlore.dev>
In-Reply-To: <49734.rc234601481@nixpkgs.nixlore.dev>
References: <49734@nixpkgs.nixlore.dev> <49734.rc234601481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49734#discussion_r234770398
X-GitHub-Login: cyraxjoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/dockd.nix b/nixos/modules/services/hardware/dockd.nix
> @@ -29,65 +31,131 @@ in
> [...]
> +       # override the paths on which the dockd executable
> +       # should lookup for the configuration and hook scripts
> +       dockd =
> +        # configure a default script content if the dockHook or undockHook hook is
> +        # set to null, specified that the user is not interested on doing nothing
> +        # with the hooks
> +        let
> +          dockHook = if cfg.dockHook == null then "exit 0" else cfg.dockHook;

The need to have `null` there as a valid option, was because I wanted to distinguish between an explicit `null` to intent "I don't care" and a string. But yes, I can just remove the possibility for `null`.  Originally I added that because if I didn't provide a default it would cause some issues on my `if` expressions when deciding on using the `xHookPath` vs `xHook`. Issues about the attribute not existing, even if the assertions that I made should have "prevented" that situation, but apparently the evaluation of the asserts are not done prior the full evaluation.... Anyway, I agree I can make it simpler.
