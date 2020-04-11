From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Sat, 11 Apr 2020 23:34:14 +0000
Message-ID: <82920.rc407123041@nixpkgs.nixlore.dev>
In-Reply-To: <82920.rc407109955@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.rc407109955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r407123041
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
> @@ -0,0 +1,497 @@
> [...]
> +        if [ ! -f ${dataDir}/secrets ]; then
> +          ${concatMapStringsSep "\n" (var: ''
> +            echo "${var}=$(tr -dc a-zA-Z0-9 </dev/urandom | head -c 64)" >> ${dataDir}/secrets
> +          '') secrets}
> +
> +          chown root:jitsi-meet ${dataDir}/secrets
> +          chmod 640 ${dataDir}/secrets
> +        fi

I don't see how, the `prosodyctl` commands need access to `/var/lib/prosody` which is `rwx------ 3 prosody prosody` (prosodyctl setuids to prosody user when run as root).
