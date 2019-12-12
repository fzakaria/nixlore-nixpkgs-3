From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.xserver.imwheel: add module
Date: Thu, 12 Dec 2019 22:52:23 +0000
Message-ID: <71052.rc357412073@nixpkgs.nixlore.dev>
In-Reply-To: <71052.rc346078979@nixpkgs.nixlore.dev>
References: <71052@nixpkgs.nixlore.dev> <71052.rc346078979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71052#discussion_r357412073
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/imwheel.nix b/nixos/modules/services/x11/imwheel.nix
> @@ -0,0 +1,69 @@
> [...]
> +  {
> +    options = {
> +      services.xserver.imwheel = {
> +        enable = mkEnableOption "IMWheel service";
> +
> +        options = mkOption {
> +          type = types.listOf types.str;
> +          default = ["--detach" "--buttons 45" "--kill"];

Hm okay I can see the `buttons` default being reasonable, but `--detach` and maybe `--kill` too can imo be added like
```nix
{
  ExecStart = "${pkgs.imwheel}/bin/imwheel" + escapeShellArgs ([
    "--detach"
    "--kill"
  ] ++ cfg.extraOptions);
}
```

This means even when the user doesn't specify them in `extraOptions`, they still get added, and the expectation is that users won't add `--detach` in `extraOptions`. It should feel like "Extra options in addition to the ones NixOS adds on its own because they always make sense to use"
