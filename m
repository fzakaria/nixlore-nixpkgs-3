From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tpm2: init
Date: Tue, 04 Feb 2020 21:44:48 +0000
Message-ID: <72029.rc374940286@nixpkgs.nixlore.dev>
In-Reply-To: <72029.patch.156b879c2e58@nixpkgs.nixlore.dev>
References: <72029@nixpkgs.nixlore.dev> <72029.patch.156b879c2e58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72029#discussion_r374940286
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
> @@ -0,0 +1,162 @@
> [...]
> +              <literal>TPM2_PKCS11_TCTI</literal>
> +            </para>
> +          </listitem>
> +        </itemizedlist>
> +      '';
> +      type = lib.types.submodule ({
> +        options = {
> +          enable = lib.mkEnableOption "common TPM2 TCTI environment variables";

One thing you might not have realized yet: You don't need to use `submodule` to nest options, you can simply nest them like normal attributes:

```nix
{
  options.foo = mkOption { ... };
  options.bar.baz = mkOption { ... };
}
```

The only reason a submodule would be used in this way is to add documentation to a set of options (in addition to each options own documentation). In this case here I think it would make more sense to have the `tctiEnvironment` description in the `enable` option, so not using `submodule` here is probably reasonable. Same can be said for your other uses of `submodule`.
