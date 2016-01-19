From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: graphite: web and api module do not work
Date: Tue, 19 Jan 2016 09:36:50 +0000
Message-ID: <12467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12467
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to use the graphite api and graphite web services for graphite but the services do not boot up in the latest unstable:

`$ journalctl -x -u graphiteApi`

```
waitress-serve[17821]: Error: Bad module 'graphite_api.app'
waitress-serve[17821]: Usage
...
```

and when trying to `services.graphite.web.enable`
`$ journalctl -x -u graphiteWeb`

```
waitress-serve[4540]: Error: Bad module 'django.core.handlers.wsgi'
waitress-serve[4540]: Usage
...
```

My graphite config:

```
  services.graphite = {
    api = {
      enable = true;
      listenAddress = "0.0.0.0";
    };
    carbon = {
      enableCache = true;
      # save disk usage by restricting to 1 bulk update per second
      config = ''
        [cache]
        MAX_CACHE_SIZE = inf
        MAX_UPDATES_PER_SECOND = 1
        MAX_CREATES_PER_MINUTE = 50
        '';
      storageSchemas = ''
        [carbon]
        pattern = ^carbon\.
        retentions = 60:90d

        [default]
        pattern = .*
        retentions = 60s:30d,300s:1y
        '';
    };
  };
```

I tried this module successfully around a year ago but i wanted to deploy it now.
Can anyone confirm this issue or am i holding the nixos config wrong?

/cc @offlinehacker

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12467
