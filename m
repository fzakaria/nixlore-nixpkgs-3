From: "chrisfarms" <chrisfarms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot use phpOptions (php.ini) without using subservices
Date: Tue, 20 May 2014 08:58:01 +0000
Message-ID: <2699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2699
X-GitHub-Login: chrisfarms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bfa56d7657e4e4d3f0180e16e20cd7e3e132d919 added a change that `PHPRC` should only be set when `enablePHP` is true when configuring Apache in the nixos `services.httpd` module.

This makes sense, but it is now seems like it's impossible to set `phpOptions` without using the subservices system to first set `enablePHP`.

I guess there should be a root `enablePHP` option for `httpd` (for consistency and to avoid this issue).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2699
