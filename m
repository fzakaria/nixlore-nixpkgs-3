From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: networking.firewall.extraCommands is not of mergeable type
Date: Tue, 14 Aug 2018 12:08:34 +0000
Message-ID: <45024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45024
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`networking.firewall.extraCommands` is of type string, so it cannot be merged. Is this intentional? 

Please consider the mergeable  type `type.lines`. Alternatively, introduce e.g. `networking.firewall.extraComposableCommands`.

### Steps to reproduce
Define networking.firewall.extraCommands in one module and also define it in a different module. 

## Technical details

`18.03`/`master`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45024
