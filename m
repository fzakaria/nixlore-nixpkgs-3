From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tarsnap often wants fsck
Date: Thu, 29 Sep 2016 18:14:41 +0000
Message-ID: <15948.c250547521@nixpkgs.nixlore.dev>
In-Reply-To: <15948@nixpkgs.nixlore.dev>
References: <15948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15948#issuecomment-250547521
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered this issue and I think I've found out its cause. Currently tarsnap NixOS service uses separate cache directories for all backups. This leads to inconsistency: after backup is completed caches of other backups are invalid and need `--fsck`.

For example, on my machine:
1. Run `tarsnap --fsck` for configurations `foo` and `bar`;
2. Run `tarsnap@foo`. observe that it works;
3. Run `tarsnap@bar`; observe that it fails;
4. Run `--fsck` for `bar`;
5. Run `tarsnap@bar`; observe that it works now;
6. Run `tarsnap@foo`; observe that it's broken.
