From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add logic to the security wrappers activation script removing old wrapper paths if they exist
Date: Tue, 21 Mar 2017 12:58:59 +0000
Message-ID: <24164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24164
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

This is specifically in reference to #23641 which addresses a regression I introduced in another PR adding setcap wrapper support with additional logic for cleaning up the legacy wrapper paths; at the time I hadn't thoroughly thought through nor tested the migration scenarios until a user experienced the problem themselves.

We went ahead and merged #23641 to unblock 17.03 and @abbradar had a good suggestion for discriminating on the active current system when checking for the legacy wrapper paths to be removed and removing them.

This ticket tracks the work we need to do _after **17.03** is released_ to cleanup the legacy wrapper paths safely.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24164
