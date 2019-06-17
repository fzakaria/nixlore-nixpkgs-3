From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cups service is restarted when no configuration changes
Date: Mon, 17 Jun 2019 18:29:31 +0000
Message-ID: <63362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63362
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```nixos-rebuild switch``` seems to always think cups needs to be restarted. I always get this when running it:

```
the following new units were started: cups-browsed.service, cups.service
````

My relevant configuration looks like this:

```
  services.printing = {
    enable = true;
    webInterface = false;
  };
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63362
