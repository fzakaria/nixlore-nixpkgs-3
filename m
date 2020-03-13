From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tpm2: init
Date: Fri, 13 Mar 2020 15:13:18 +0000
Message-ID: <72029.rc392289933@nixpkgs.nixlore.dev>
In-Reply-To: <72029.patch.156b879c2e58@nixpkgs.nixlore.dev>
References: <72029@nixpkgs.nixlore.dev> <72029.patch.156b879c2e58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72029#discussion_r392289933
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
> @@ -0,0 +1,175 @@
> [...]
> +
> +in {
> +  options.security.tpm2 = {
> +    enable = lib.mkEnableOption "Trusted Platform Module 2 support";
> +
> +    tssUser = lib.mkOption {
> +      description = "Name of the tpm device-owner and service user, set if " +
> +                    "applyUdevRules is set";

This formatting is very unconventional, you can just use
```nix
{
  description = ''
    Name of the ...
    applyUdevRules
  '';
}
```

Same for all the other places
