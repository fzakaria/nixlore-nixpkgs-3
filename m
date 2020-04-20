From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/virtualisation.podman: Init module
Date: Mon, 20 Apr 2020 21:06:28 +0000
Message-ID: <85604.rc411692265@nixpkgs.nixlore.dev>
In-Reply-To: <85604.patch.f0a92ef1d98a@nixpkgs.nixlore.dev>
References: <85604@nixpkgs.nixlore.dev> <85604.patch.f0a92ef1d98a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85604#discussion_r411692265
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/podman.nix b/nixos/tests/podman.nix
> @@ -0,0 +1,30 @@
> +# This test runs podman and checks if simple container starts
> +
> +import ./make-test-python.nix (
> +  { pkgs, ... }: {
> +    name = "podman";
> +    meta = with pkgs.stdenv.lib.maintainers; {
> +      maintainers = [ adisbladis ];

Could use the team here as well?

```suggestion
    meta = with pkgs.stdenv.lib {
      maintainers = teams.podman.members;;
```
