From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] syslog-ng: 3.6.2 -> 3.9.1
Date: Mon, 13 Feb 2017 17:12:02 +0000
Message-ID: <22752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22752
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz this fixes https://github.com/NixOS/nixpkgs/issues/20153.

Since syslog-ng is currently broken on 16.09 this should be cherry-picked on `release-16.09`.

I tested it with the following configuration:

```nix
{
  services.syslog-ng = {
    enable = true;
    extraConfig = ''
      source s_network_tcp {
        network (
          ip("0.0.0.0")
          port(601)
          transport("tcp")
        );
      };
     
      destination d_devlog {
        unix-dgram(
          /dev/log
          flags(syslog-protocol)
        );
      };
     
      log {
        source(s_network_tcp);
        destination(d_devlog);
      };
    '';
  };
}
```

If I then log a message using:

```
logger --server=localhost --tcp "Hello World"
```

I see the following in my `journalctl`:

```
Feb 13 18:07:15 bas.van.dijk.lumi syslog-ng[13387]: 1 2017-02-13T18:07:15+01:00 localhost 1 - - - 2017-02-13T18:07:15.046465+01:00 bas.van.dijk.lumi bas.van.dijk - - [timeQuality tzKnown="1" isSynced="1" syncAccuracy="229387"] Hello World
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22752
base-commit: 8d853d0190b90695f8324c509285d651204d2313
