From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] replace deprecated usage of PermissionsStartOnly (part 2)
Date: Mon, 13 May 2019 14:17:09 +0000
Message-ID: <56265.c491841298@nixpkgs.nixlore.dev>
In-Reply-To: <56265@nixpkgs.nixlore.dev>
References: <56265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56265#issuecomment-491841298
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`timesyncd` is disabled inside containers, so that also explains why the test fails inside a container but succeeds on my machine outside a container, because there is no unit that pulls in `systemd-tmpfiles-setup.service`

```
    services.timesyncd = {
      enable = mkOption {
        default = !config.boot.isContainer;
        type = types.bool;
        description = ''
          Enables the systemd NTP client daemon.
        '';
      };
```

but yes. lets fix nixops instead, and  restore the old behaviour of upstream systemd.
