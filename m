From: "Litarvan" <Litarvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: IntelliJ Ultimate - 403 Forbidden when downloading
Date: Sat, 17 Jun 2017 19:03:10 +0000
Message-ID: <26674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26674
X-GitHub-Login: Litarvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Installing package `nixos.idea.idea-ultimate` fails when downloading IntelliJ tar

```bash
$ nix-env -iA nixos.idea.idea-ultimate
installing ‘idea-ultimate-2017.1’
...

trying https://download.jetbrains.com/idea/ideaIU-2017.1.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   154  100   154    0     0    397      0 --:--:-- --:--:-- --:--:--  1026
100  638k  100  638k    0     0   385k      0  0:00:01  0:00:01 --:--:--  385k

curl: (22) The requested URL returned error: 403 Forbidden
error: cannot download ideaIU-2017.1.tar.gz from any mirror
builder for ‘/nix/store/vmi4z22q7xjf56chg0fcy5i0qf2hn2ns-ideaIU-2017.1.tar.gz.drv’ failed with exit code 1
```

### Steps to reproduce

```bash
$ nix-env -iA nixos.idea.idea-ultimate
```

## Technical details

* System: `17.03.1203.58e227052d (Gorilla)`
* Nix version: `nix-env (Nix) 1.11.8`
* Nixpkgs version: `"17.03.1203.58e227052d"`
* Sandboxing enabled: `build-use-sandbox = false`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26674
