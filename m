From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ergo: init at 3.2.5
Date: Tue, 26 May 2020 15:34:14 +0000
Message-ID: <88881.rc430506088@nixpkgs.nixlore.dev>
In-Reply-To: <88881.patch.fdc48e5c7eec@nixpkgs.nixlore.dev>
References: <88881@nixpkgs.nixlore.dev> <88881.patch.fdc48e5c7eec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88881#discussion_r430506088
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ergo.nix b/nixos/modules/services/networking/ergo.nix
> @@ -0,0 +1,143 @@
> [...]
> +      enable = mkEnableOption "Ergo service";
> +
> +      dataDir = mkOption {
> +        type = types.path;
> +        default = "/var/lib/ergo";
> +        description = ''
> +          The data directory for the Ergo node.
> +        '';

Multiline description is probably not needed.

```suggestion
        description = "The data directory for the Ergo node.";
```
