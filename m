From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: eduroam SSL incompatibilities
Date: Sat, 31 Aug 2019 09:54:59 +0000
Message-ID: <67540.c526817669@nixpkgs.nixlore.dev>
In-Reply-To: <67540@nixpkgs.nixlore.dev>
References: <67540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67540#issuecomment-526817669
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be related to the IPv6 issues other people already experienced.
In [your output of the diagnostic script](https://gist.github.com/eadwu/eea0755ca1233617f32328bffbf96cb5) the HTTPS connections succeeds via IPv4 but not with IPv6 (last six tests).
The output of `curl -v -I -6 https://cache.nixos.org/` might be interesting as well (with the `-v` option; and maybe additionally something like `host -t aaaa cache.nixos.org`).

The following Discourse threads might be interesting regarding this issue:
- https://discourse.nixos.org/t/improvements-to-cache-nixos-org-help-test-the-new-config/3620
- https://discourse.nixos.org/t/the-nixos-cache-is-now-hosted-by-fastly/1061
