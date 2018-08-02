From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: module openvpn: Document @-symbol usage in ExecStart
Date: Thu, 02 Aug 2018 18:06:30 +0000
Message-ID: <44374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44374
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Module openvpn contains:
```
serviceConfig.ExecStart = "@${openvpn}/sbin/openvpn openvpn --suppress-timestamps --config ${configFile}";
```
, which certainly *looks* wrong, although it probably isn't. It can use a comment explaining what is happening. 

Possibly documented here: https://www.freedesktop.org/software/systemd/man/systemd.unit.html#Description

## Technical details

`master` and `18.03`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44374
