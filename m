From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Example in nixos-container docs is broken
Date: Fri, 17 Apr 2015 05:43:25 +0000
Message-ID: <7421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7421
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://nixos.org/releases/nixos/14.12/nixos-14.12.374.61adf9e/manual/ch-containers.html, this example doesn't work (curl hangs).
```
$ nixos-container update foo --config 'services.httpd.enable = true; \
  services.httpd.adminAddr = "foo@example.org";'

$ curl http://$(nixos-container show-ip foo)/
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 3.2 Final//EN">…
```
It can be fixed by adding `networking.firewall.enable = false;` inside the container config.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7421
