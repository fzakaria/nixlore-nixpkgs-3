From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add udev rules for Ledger devices
Date: Sun, 10 Feb 2019 22:52:24 +0000
Message-ID: <39950.c462187280@nixpkgs.nixlore.dev>
In-Reply-To: <39950@nixpkgs.nixlore.dev>
References: <39950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39950#issuecomment-462187280
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai's addition was necessary for this to work in my case too, and I use i3. @chris-martin maybe `OWNER` should be added in this module?

---

**EDIT**: The `uaccess` tag only works if the rule is sourced in a file with id < 73, so that explains why it wasn't working when added to `extraRules` (which appends to a `99-` file).
