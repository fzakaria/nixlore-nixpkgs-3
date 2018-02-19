From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ACME v2 [support for wildcard certificates]
Date: Mon, 19 Feb 2018 06:14:26 +0000
Message-ID: <35168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35168
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Let's Encrypt should roll out new protocol version with subdomain wildcards support on February 27, 2018 https://letsencrypt.org/2017/07/06/wildcard-certificates-coming-jan-2018.html
So plan is
- [ ] support ACME v2 in `acme` service
- [ ] don't use `services.nginx.virtualHosts.<name>.serverName` for certificate names, instead always use just `services.nginx.virtualHosts.<name>`, that's because `serverName` may contain regular expression and not just name.

### Steps to reproduce

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35168
