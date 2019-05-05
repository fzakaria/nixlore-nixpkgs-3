From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/guix: init at 1.0.0
Date: Sun, 05 May 2019 10:30:03 +0000
Message-ID: <56430.rc281014952@nixpkgs.nixlore.dev>
In-Reply-To: <56430.rc280992528@nixpkgs.nixlore.dev>
References: <56430@nixpkgs.nixlore.dev> <56430.rc280992528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56430#discussion_r281014952
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/guix.nix b/nixos/modules/services/development/guix.nix
> @@ -0,0 +1,118 @@
> [...]
> +      description = "Build daemon for GNU Guix";
> +      serviceConfig = {
> +        ExecStart="/var/guix/profiles/per-user/root/current-guix/bin/guix-daemon --build-users-group=guixbuild";
> +        Environment="GUIX_LOCPATH=/var/guix/profiles/per-user/root/guix-profile/lib/locale";
> +        RemainAfterExit="yes";
> +        StandardOutput="syslog";
> +        StandardError="syslog";
> +        TaskMax= "8192";

You should absolutely include the comment that they also use upstream in guix:
```
# See <https://lists.gnu.org/archive/html/guix-devel/2016-04/msg00608.html>.
# Some package builds (for example, go@1.8.1) may require even more than
# the default of 1024 tasks.
```
