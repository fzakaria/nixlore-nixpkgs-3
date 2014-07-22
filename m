From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] privoxy: upstart to systemd conversion, actions file editing
Date: Tue, 22 Jul 2014 18:03:47 +0000
Message-ID: <3344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3344
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PRIVOXY CURRENTLY DOES NOTHING.

If no actions or filter files are specified, which is what is does now, privoxy performs no actions or filtering.
This can be seen by enabling privoxy and loading the following page. 
http://config.privoxy.org/show-url-info?url=nixos.org

This commit copies the upstream actions and filters installed with privoxy to /var/lib/privoxy and includes them into the configuration file. This restores privoxy's expected behavior.

I also added an option to enable the configuration editor that is accessible to proxy users. This is why the configuration now lives in /var/lib/privoxy.

Managing the filtering configuration would be nice but becomes complicated fast, if someone had a static filter file they could always write it to the nix store and include it using 'extraConfig'.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3344
base-commit: 47f84c63bb09904a38952fedc44ca17d64aada40
