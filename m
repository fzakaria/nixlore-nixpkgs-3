From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AppArmor fails to load with kernel 5.1.0
Date: Sat, 11 May 2019 15:01:57 +0000
Message-ID: <61145.c491518335@nixpkgs.nixlore.dev>
In-Reply-To: <61145@nixpkgs.nixlore.dev>
References: <61145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61145#issuecomment-491518335
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Off the top of my head I'd guess that this is related to `securityfs` not being mounted; is it? (should be at `/sys/kernel/security`). I recently tweaked the ordering of the apparmor unit, so this *could* be fallout from that (EDIT: probably not).
