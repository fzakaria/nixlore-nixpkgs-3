From: "noisesfromspace" <noisesfromspace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: audit.log rotation
Date: Wed, 18 Dec 2024 09:17:01 +0000
Message-ID: <44059.c2550788302@nixpkgs.nixlore.dev>
In-Reply-To: <44059@nixpkgs.nixlore.dev>
References: <44059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44059#issuecomment-2550788302
X-GitHub-Login: noisesfromspace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse @coretemp @ljxfstorm It's been a while but I got so annoyed with my audit log getting 50gb plus that I found this logrotate settings to work: https://github.com/martijnboers/nixos/blob/master/nixos/modules/auditd.nix#L26-L43

```
services.logrotate = {
      enable = true;
      checkConfig = false; # auth.log is root owned
      settings = {
        header = {
          dateext = true;
        };
        "/var/log/audit/audit.log" = {
          frequency = "daily";
          rotate = 4;
          compress = true;
          missingok = true;
          notifempty = true;
          create = "0600 root root";
          postrotate = "systemctl reload auditd";
        };
      };
    };
```

The `reload` might need to changed to a `restart` as I believe `auditd` doesn't offer such function.
