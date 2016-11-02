From: "mbrgm" <mbrgm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] smokeping service: Fix permissions in $smokepingHome
Date: Wed, 02 Nov 2016 12:21:42 +0000
Message-ID: <20085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20085
X-GitHub-Login: mbrgm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the prestart config of the smokeping service, smokeping is executed
initially. This happens as the user root and writes some files to
$smokepingHome, which can't be overwritten by the smokeping user. This
gives an error message.

I fixed this by moving the chown step after the initial smokeping runs,
so that it also affects the generated files.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20085
base-commit: f64933596c58329d59eae7485f4868b53955fc3a
