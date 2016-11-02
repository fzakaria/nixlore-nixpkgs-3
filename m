From: "polendri" <polendri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.ddclient not linking /etc/ddclient.conf
Date: Wed, 02 Nov 2016 17:02:31 +0000
Message-ID: <20101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20101
X-GitHub-Login: polendri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After upgrading, ddclient fails to start due to `/etc/ddclient.conf` being missing, doubtless due to 9f4775dbb509602b3a65f26aac708c1dabf79a4f (which changes `services.ddclient` to use `environment.etc`). I'm able to manually define files (e.g. `test.conf`) using environment.etc, but if I try to manually define a file named `ddclient.conf` using `environment.etc`, no corresponding file appears in `/etc` after a rebuild. I'm not sure whether that's a symptom of the same underlying problem, or whether that's just a conflict with the `environment.etc` defined in `ddclient.nix` somehow.

No errors are displayed during the rebuild to explain why the file fails to be linked.

### Steps to reproduce

My ddclient config:

    services.ddclient = {
      enable = true;
      use = "web, web=dynamicdns.park-your-domain.com/getip";
      protocol = "namecheap";
      server = "dynamicdns.park-your-domain.com";
      username = "domain.com";
      password = "password";
      domain = "@";
    };

## Technical details

* System: 17.03pre94694.fa4167c (Gorilla)
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: "17.03pre94694.fa4167c"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20101
