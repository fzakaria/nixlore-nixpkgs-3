From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tpm2: init
Date: Tue, 29 Oct 2019 12:11:33 +0000
Message-ID: <72029.rc340037920@nixpkgs.nixlore.dev>
In-Reply-To: <72029.patch.156b879c2e58@nixpkgs.nixlore.dev>
References: <72029@nixpkgs.nixlore.dev> <72029.patch.156b879c2e58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72029#discussion_r340037920
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
> @@ -0,0 +1,120 @@
> [...]
> +  };
> +
> +  config = lib.mkIf cfg.enable (lib.mkMerge [
> +    {
> +      services.udev.extraRules = lib.optionalString cfg.applyUdevRules (udevRules cfg.tssUser cfg.tssGroup);
> +
> +      users.users = lib.mkIf (cfg.tssUser != null) {
> +        "${cfg.tssUser}" = {

You could do this as well, same for `users.groups`
```nix
users.users.${cfg.tssUser} = lib.mkIf (cfg.tssUser != null) {
  isSystemUser = true;
}
```

However usually such `user`/`group` options are of type `types.str` without allowing `null`, and the check is done as `mkIf (cfg.tssUser == "tss")` (meaning, only create this user in the module when the default value is used). I'd recommend doing that here
