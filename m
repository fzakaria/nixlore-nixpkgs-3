From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox sync module broken (fails to build)
Date: Fri, 05 May 2017 08:26:57 +0000
Message-ID: <25530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25530
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
stripping (with flags -S) in /nix/store/zy76r0fblp0p0agzs9bsiqbisj8p350j-python2.7-tokenserver-1.2.11/lib
patching script interpreter paths in /nix/store/zy76r0fblp0p0agzs9bsiqbisj8p350j-python2.7-tokenserver-1.2.11
Found duplicated packages in closure for dependency 'requests':
  requests 2.13.0 (/nix/store/h2lxx5afm9hs736x72x2dsvazv2xccjh-python2.7-requests-2.13.0/lib/python2.7/site-packages)
  requests 1.2.3 (/nix/store/mp4wamnzacdb1142bv1nbwvv8ig7j7wm-python2.7-requests-1.2.3/lib/python2.7/site-packages)

Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.
builder for ‘/nix/store/a6vnwbqf10vngy7kw6vn2pqb0qmq0dn4-python2.7-tokenserver-1.2.11.drv’ failed with exit code 1
```


### Steps to reproduce

Set `services.firefox.syncserver.enable = true;` and rebuild

## Technical details
- System: 17.03.1091.dc7dc77cde (Gorilla)
- Nix version: nix-env (Nix) 1.11.8
- Nixpkgs version: "17.03.1091.dc7dc77cde"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25530
