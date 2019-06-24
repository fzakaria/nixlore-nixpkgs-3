From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moodle: init at 3.7.1
Date: Mon, 24 Jun 2019 21:19:22 +0000
Message-ID: <63634.rc296920077@nixpkgs.nixlore.dev>
In-Reply-To: <63634.rc296846359@nixpkgs.nixlore.dev>
References: <63634@nixpkgs.nixlore.dev> <63634.rc296846359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63634#discussion_r296920077
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/moodle.nix b/nixos/modules/services/web-apps/moodle.nix
> @@ -0,0 +1,265 @@
> [...]
> +            </Directory>
> +          '';
> +        }
> +      ]) ];
> +    };
> +
> +    systemd.tmpfiles.rules = [
> +      "d '${stateDir}' 0750 ${user} ${group} - -"

`"d"` will create and set permissions but not delete as you mention. This will not `chown` or `chmod` existing directories (you would need an additional `"Z"` entry for that).

So far my policy with `tmpfiles` so far has been to simply use `"d"` for hard coded directories under `/var`, and additionally use `"Z"` for anything else.
