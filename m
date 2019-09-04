From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sympa: init at 6.2.52 + NixOS module
Date: Wed, 04 Sep 2019 09:48:18 +0000
Message-ID: <65397.rc320670660@nixpkgs.nixlore.dev>
In-Reply-To: <65397.patch.097ab90850d9@nixpkgs.nixlore.dev>
References: <65397@nixpkgs.nixlore.dev> <65397.patch.097ab90850d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65397#discussion_r320670660
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/sympa.nix b/nixos/modules/services/mail/sympa.nix
> @@ -0,0 +1,601 @@
> [...]
> +          chmod u+w ${dataDir}/etc/sympa.conf
> +          echo -n "db_passwd " >> ${dataDir}/etc/sympa.conf
> +          cat ${cfg.database.passwordFile} >> ${dataDir}/etc/sympa.conf
> +        ''}
> +
> +        cp -af ${pkg}/static_content ${dataDir}/
> +        # Yes, wwsympa needs write access to static_content..
> +        chmod -R u+w,a+X ${dataDir}/static_content/

I think probably all of those could be done with `tmpfiles` as well
- There's the `C` to copy files and `r` to remove a previously copied file
- There's `F` to write a string to a file

And the mode can be adjusted with it as well. I haven't tried this myself and I'm not entirely sure if it would work. Such a `preStart` script might be easier too, feel free to decide on your own what's best.
