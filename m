From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] signal-desktop: bumps for 19.03
Date: Wed, 22 May 2019 18:49:44 +0000
Message-ID: <61886.c494920559@nixpkgs.nixlore.dev>
In-Reply-To: <61886@nixpkgs.nixlore.dev>
References: <61886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61886#issuecomment-494920559
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli thanks for the backport :)

> We should probably always backport signal-desktop version bumps to the stable release.

Yes, that was a bit unfortunate... :o Normally I backport a bunch of updates ~30 days before the version on the stable channel expires (can e.g. be extracted from `libexec/resources/app.asar` -> `{"buildExpiration":1563316653000}` -> `date --date="@1563316653"` -> Wed Jul 17 00:37:33 CEST 2019). But it seems like I forgot to add a reminder to my calendar after the last backport (probably because there was no backport for 19.03 yet).

Backporting every update individually would unfortunately significantly increase my workload as I don't use a stable channel and have to use VMs for testing (I'm not sure if there was ever a problem, but I don't want to risk it and skip testing). If someone has time for it that would be great, if not I would continue as before and give my best to not miss any backports (could probably add a periodic reminder after that branch-offs as well to add a new reminder for the stable channel).
