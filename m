From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/restic: init
Date: Sat, 21 Apr 2018 07:48:07 +0000
Message-ID: <38948.c383275602@nixpkgs.nixlore.dev>
In-Reply-To: <38948@nixpkgs.nixlore.dev>
References: <38948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38948#issuecomment-383275602
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested with:

```nix
{...}: {
  services.restic.backups.mybackup = {
    directories = ["/tmp/foo"];
    repository = "/tmp/backup";
    passwordFile = "/etc/nixos/secrets/restic-password";
    initialize = true;
  };
}
```
