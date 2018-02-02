From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: shotwell broken by gexiv2 upgrade
Date: Fri, 02 Feb 2018 01:27:31 +0000
Message-ID: <34512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34512
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The shotwell package was broken by the update to gexiv2 in effa9e40457e801577b672dadbcc169fd1ad20a3

### Steps to reproduce

`nix-env -e shotwell`

The failure you get is:

```
error: Package `gexiv2' not found in specified Vala API directories or GObject-Introspection GIR directories
```

I suspect that if hydra were on-line right now you could get the same detail from there.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34512
