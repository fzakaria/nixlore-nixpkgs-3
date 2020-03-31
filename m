From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgbackup: Improve documentation
Date: Tue, 31 Mar 2020 08:15:53 +0000
Message-ID: <83529.rc400724396@nixpkgs.nixlore.dev>
In-Reply-To: <83529.patch.c027937d9aae@nixpkgs.nixlore.dev>
References: <83529@nixpkgs.nixlore.dev> <83529.patch.c027937d9aae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83529#discussion_r400724396
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.xml b/nixos/modules/services/backup/borgbackup.xml
> @@ -0,0 +1,180 @@
> [...]
> +      { rootBackup = {
> +          paths = "/";
> +          exclude = [ "/nix" "/path/to/local/repo" ];
> +          repo = "/path/to/local/repo";
> +          doInit = true;
> +          encryption = {
> +            mode = "repokey";
> +            passphrase = "secret";

Can you warn about the `passphrase` being world-readable and recommend using `passCommand`?
