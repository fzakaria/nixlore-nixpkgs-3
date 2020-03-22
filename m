From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: init
Date: Sun, 22 Mar 2020 18:06:15 +0000
Message-ID: <83132.rc396123351@nixpkgs.nixlore.dev>
In-Reply-To: <83132.patch.8af2e26211d8@nixpkgs.nixlore.dev>
References: <83132@nixpkgs.nixlore.dev> <83132.patch.8af2e26211d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83132#discussion_r396123351
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/webhook.nix b/nixos/modules/services/networking/webhook.nix
> @@ -0,0 +1,189 @@
> [...]
> +              default = config._module.args.name;
> +              description = "specifies the ID of your hook. This value is used to create the HTTP endpoint (http://yourserver:port/hooks/your-hook-id)";
> +            };
> +            execute-command = mkOption {
> +              type = types.str;
> +              description = "specifies the command that should be executed when the hook is triggered";
> +            };
> +            command-working-directory = mkOption {

```suggestion
            workingDirectory = mkOption {
```
