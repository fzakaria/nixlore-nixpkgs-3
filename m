From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crashplan-small-business: init at 6.6.0
Date: Tue, 20 Feb 2018 19:18:08 +0000
Message-ID: <32761.rc169429212@nixpkgs.nixlore.dev>
In-Reply-To: <32761.patch.f24b642587db@nixpkgs.nixlore.dev>
References: <32761@nixpkgs.nixlore.dev> <32761.patch.f24b642587db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32761#discussion_r169429212
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/crashplan-small-business.nix b/nixos/modules/services/backup/crashplan-small-business.nix
> @@ -0,0 +1,89 @@
> [...]
> +    systemd.services.crashplansb = {
> +      description = "CrashPlan Backup Engine";
> +
> +      wantedBy = [ "multi-user.target" ];
> +      after    = [ "network.target" "local-fs.target" ];
> +
> +      preStart = ''
> +        ensureDir() {

On my end, `install -d -m $mode $1` accomplishes the same thing.
