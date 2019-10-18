From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/moinmoin: init module
Date: Fri, 18 Oct 2019 01:13:50 +0000
Message-ID: <68327.rc336287239@nixpkgs.nixlore.dev>
In-Reply-To: <68327.r303620211@nixpkgs.nixlore.dev>
References: <68327@nixpkgs.nixlore.dev> <68327.r303620211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68327#discussion_r336287239
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/moin.nix b/nixos/modules/services/web-apps/moin.nix
> @@ -0,0 +1,291 @@
> [...]
> +      });
> +    };
> +
> +    systemd.tmpfiles.rules = [
> +      "d  /run/moin            0750 ${user} ${group} - -"
> +      "d  ${dataDir}           0550 ${user} ${group} - -"
> +    ]
> +    ++ (concatLists (flip mapAttrsToList cfg.wikis (wikiIdent: wiki: [

Is there any concept of 'migrations' in `moinmoin` which might have some problems introduced during version upgrades here (particularly the `C` entries in your `tmpfiles`)? While I do like the declarative nature of `tmpfiles` I have concerns that `tmpfiles` may not be flexible enough **if** upgrading between versions of `moinmoin` requires special handling.

I'm not familiar with `moinmoin` as a sysadmin, so if my question is of no concern please disregard.
