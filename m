From: "haras-unicorn" <haras-unicorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: add systemd unit boundBy option
Date: Fri, 03 Apr 2026 10:15:01 +0000
Message-ID: <43600.c4182872960@nixpkgs.nixlore.dev>
In-Reply-To: <43600@nixpkgs.nixlore.dev>
References: <43600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43600#issuecomment-4182872960
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if anyone else stumbles upon this

> [@peterhoeg](https://github.com/peterhoeg) this was more of a problem than I thought. The main problem is that the current code uses nix to reverse the condition and then uses symlinks for requires/requiredby. I'll need to check the systemd docs if boundBy bindsTo relations can be added via symlinks.

from `man systemd.unit`

>       Note: WantedBy=, RequiredBy=, and UpheldBy= are used in the [Install] section to create symlinks in .wants/,
       .requires/, and .upholds/ directories. They cannot be used directly as a unit configuration setting.

       Note: ConsistsOf=, BoundBy=, RequisiteOf=, ConflictedBy= are created implicitly along with their reverses and cannot
       be specified directly.

so the main reason it seems is that the latter four options dont go by symlinks
i think this is a "limitation" in systemd so the current options in nixpkgs are to be expected
it s the same reason there are no `consistsOf`, `requisiteOf` and `conflictedBy` options
