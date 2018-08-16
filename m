From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syslog-ng: fix reload service
Date: Thu, 16 Aug 2018 15:18:35 +0000
Message-ID: <45078.rc210637746@nixpkgs.nixlore.dev>
In-Reply-To: <45078.rc210511050@nixpkgs.nixlore.dev>
References: <45078@nixpkgs.nixlore.dev> <45078.rc210511050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45078#discussion_r210637746
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/syslog-ng.nix b/nixos/modules/services/logging/syslog-ng.nix
> @@ -85,10 +85,11 @@ in {
>        after = [ "multi-user.target" ]; # makes sure hostname etc is set
>        serviceConfig = {
>          Type = "notify";
> +        PIDFile = "${pidFile}";

No, use this:

```nix
{
  PIDFile = pidFile;
  ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
}
```

As I said initially
