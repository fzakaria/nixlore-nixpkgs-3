From: "third3ye" <third3ye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Application.ini does not refer correctly
Date: Mon, 16 Jun 2014 03:25:08 +0000
Message-ID: <2960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2960
X-GitHub-Login: third3ye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "Application.ini" provided with Thunderbird does not correctly set the path to the icon location. Visa vi it refers to '$out/lib/thunderbird-17.0.11esr', which doesn't exist, but '$out/lib/thunderbird-17.0.11' does. To remedy this problem I added a new variable called 'verName" which adds 'esr' after the variable '$version'. Then change the variables necessary so that the build process sets working references.

Fuuzetsu suggested putting the verName variable inside of mkDerivation. I cannot surmise.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2960
base-commit: 5f960cc8931450b2c62327f4beb928e65c226a66
