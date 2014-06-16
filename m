From: "third3ye" <third3ye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Thunderbird's Icon is not showing in menus
Date: Mon, 16 Jun 2014 02:44:16 +0000
Message-ID: <2958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2958
X-GitHub-Login: third3ye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is caused by the fact that the thunderbird library folder is not called 'thunderbird-17.0.11esr', but 'thunderbird-17.0.11'. I've implemented a "hackish" solution (without using sed, awk or cut - because I'm a complete newb) where there is a "friendlyVersion" variable that is simply a carbon copy of the version variable, minus the three last characters.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2958
base-commit: 5f960cc8931450b2c62327f4beb928e65c226a66
