From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nginx-sso: init at 0.15.1 (+ nixos service/test)
Date: Tue, 29 Jan 2019 18:50:42 +0000
Message-ID: <53002.rc251967746@nixpkgs.nixlore.dev>
In-Reply-To: <53002.patch.43fcfc274d5b@nixpkgs.nixlore.dev>
References: <53002@nixpkgs.nixlore.dev> <53002.patch.43fcfc274d5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53002#discussion_r251967746
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/nginx-sso.nix b/nixos/modules/services/security/nginx-sso.nix
> @@ -0,0 +1,56 @@
> [...]
> +in {
> +  options.services.nginx.sso = {
> +    enable = mkEnableOption "nginx-sso service";
> +
> +    configuration = mkOption {
> +      type = types.attrsOf types.unspecified;
> +      default = {};
> +      example = {

You need to do

```nix
{
  example = literalExample ''
    {
      listen = { addr = "127.0.0.1"; port = 8000; };
      # ...
    }
  '';
}
```

in order for it to show up correctly formatted in the docs
