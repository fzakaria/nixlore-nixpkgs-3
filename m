From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-bootstrap-tools: add libssp to allow stack protector to work
Date: Sun, 08 Mar 2020 07:47:11 +0000
Message-ID: <80497.r370810888@nixpkgs.nixlore.dev>
In-Reply-To: <80497@nixpkgs.nixlore.dev>
References: <80497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80497#pullrequestreview-370810888
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_I'm a bit late, but anyway..._

:+1: though I trust you on this change being sufficient to fix those 32-bit ARMs.  These libs are tiny (27k together on x86_64) and adding them seems very unlikely to break anything.
- - -
I still have no idea why platforms differ in needing this stack-protector stuff during bootstrap, but that doesn't seem important.  Also it's unclear to me how to choose between `*.a` and `*.so` for bootGCC libs; static ones seem safer if they work, with respect to the risk of retaining references when using the resulting boodstrap tools... so :+1: for choosing that here.
