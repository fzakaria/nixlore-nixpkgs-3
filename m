From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Document how to "determined the impact on package closure size"
Date: Sun, 02 Dec 2018 06:07:37 +0000
Message-ID: <51368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51368
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The PR template says: "(by running nix path-info -S before and after)"

I think that's not very clear. I have created a one-liner that directly outputs the result as text.

Should i create a bash script that expects the old and new path as parameter and outputs the result that you can put directly in your PR?

We can also explain it in more detail on https://nixos.org/nixpkgs/manual/#chap-submitting-changes

### Steps to reproduce

I have mumble installed from 18.09 channel (it's broken) and create a PR to fix it.
```
$ BEFORE=$(nix path-info -S /run/current-system/sw/bin/mumble | cut -d' ' -f3); AFTER=$(nix path-info -S /nix/store/ynq5fwv8n9m5vb2qy5zfl1dn164dhiw8-mumble-1.2.19 | cut -d' ' -f3); PERCENT=$(nix run nixpkgs.bc -c bc <<< "scale=2;$AFTER * 100 / $BEFORE - 100"); DIFF=$(nix run nixpkgs.bc -c bc <<< "scale=2;($AFTER - $BEFORE) / 1000000"); echo "Closure size change $PERCENT% ($DIFF MB)."
Closure size change 0% (0 MB).
```
Other output examples:

- `Closure size change 2.56% (9.09 MB)`
- `Closure size change -2.48% (-8.99 MB)`

The second path is from my fix.
```
[davidak@X230:~]$ nix path-info -S /run/current-system/sw/bin/mumble | cut -d' ' -f3
363869624

[davidak@X230:~]$ nix path-info -S /nix/store/ynq5fwv8n9m5vb2qy5zfl1dn164dhiw8-mumble-1.2.19 | cut -d' ' -f3
363869672
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51368
