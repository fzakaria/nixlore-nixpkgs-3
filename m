From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: init
Date: Sun, 18 Mar 2018 23:29:58 +0000
Message-ID: <36927.rc175309392@nixpkgs.nixlore.dev>
In-Reply-To: <36927.rc175308680@nixpkgs.nixlore.dev>
References: <36927@nixpkgs.nixlore.dev> <36927.rc175308680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36927#discussion_r175309392
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -0,0 +1,579 @@
> [...]
> +            default = "";
> +          };
> +
> +          postCreate = mkOption {
> +            type = types.lines;
> +            description = ''
> +              Shell commands to run after <command>borg create</command>. The name
> +              of the created archive is stored in <literal>$achiveName</literal>.

I agree about snake_case being more common, and it's what I use myself. But the module currently mixes styles: e.g. $archive_name and $extraInitArgs. That should be fixed, either way.

You know what, I think that since some variables are inherited from the NixOS config, with lowerCamelCase, it feels weird to convert them to $snake_case. How about making _all_ shell variables that are exposed (documented) as part of the module interface $lowerCamelCase?
