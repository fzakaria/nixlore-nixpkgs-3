From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.dconf: fix build on Darwin
Date: Sat, 16 Feb 2019 03:10:43 +0000
Message-ID: <55800.c464278391@nixpkgs.nixlore.dev>
In-Reply-To: <55800@nixpkgs.nixlore.dev>
References: <55800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55800#issuecomment-464278391
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should try to support BSD systems. But not all bsd systems use lld. You could make the condition !stdenv.cc.bintools.isGNU. I’m not sure if it works though.

Anyway this is a temporary fix so what ever you think makes sense is okay. Eventually the fix will be available via dconf update.

Sent from my iPhone

> On Feb 15, 2019, at 4:33 PM, Wael Nasreddine <notifications@github.com> wrote:
>
> @matthewbauer do we officially support BSD systems? This affects them too AFAIK from the linked issue.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub, or mute the thread.
