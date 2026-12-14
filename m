From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/discourse: restrict permission of mail-receiver service state directory
Date: Mon, 14 Dec 2026 21:07:54 +0000
Message-ID: <601956.rc4920240574@nixpkgs.nixlore.dev>
In-Reply-To: <601956.rc4912360796@nixpkgs.nixlore.dev>
References: <601956@nixpkgs.nixlore.dev> <601956.rc4912360796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601956#discussion_r4920240574
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/discourse.nix b/nixos/tests/discourse.nix
> @@ -207,6 +213,9 @@ in
>            'curl -sS -f https://${discourseDomain}/posts -X POST -H "Content-Type: application/json" -H "Api-Key: $(<api_key)" -H "Api-Username: system" -d \'${request}\' ',
>        )
> 
> +      # Creating API keys is only possible as discourse user
> +      discourse.fail("sudo -u unprivileged discourse-rake api_key:create_master[secondary]")

right, that would be simpler. changed it.
