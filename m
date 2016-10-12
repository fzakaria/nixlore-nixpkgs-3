From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Intltool refers to a broken URL
Date: Wed, 12 Oct 2016 12:36:49 +0000
Message-ID: <19487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19487
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you `nix-build -A intltool` on 7098404505003887b62cdee10ee74dfa56ead741, it barfs with

```
trying https://anonscm.debian.org/viewvc/pkg-gnome/desktop/unstable/intltool/debian/patches/perl5.22-regex-fixes?revision=47255&view=co
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
```

And indeed the URL fails. I'm not sure if it's a data loss issue on the upstream server (other revisions seem to still work fine) or when it broke, but this prevents common packages like `mesa` from building.

cc @7c6f434c

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19487
