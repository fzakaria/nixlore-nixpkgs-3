From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add NixOS module: xidlehook
Date: Fri, 20 Dec 2019 21:12:14 +0000
Message-ID: <76063.rc360576540@nixpkgs.nixlore.dev>
In-Reply-To: <76063.rc360354541@nixpkgs.nixlore.dev>
References: <76063@nixpkgs.nixlore.dev> <76063.rc360354541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76063#discussion_r360576540
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xidlehook.nix b/nixos/modules/services/x11/xidlehook.nix
> @@ -0,0 +1,225 @@
> [...]
> +            '';
> +          }
> +        ];
> +        # We use uniq here because conflicting definitions of the list of timers should
> +        # be brought to the attention of the user.  Just appending one to the other
> +        # usually would not make sense and definitely should not be done implicitly and
> +        # silently.
> +        type = types.uniq (types.listOf (types.submodule {

It doesn't make sense to me to ever merge timer lists because the durations are relative -- inserting a timer entry delays all the timers after it.  For example, if you wish screens to lock after 10 minutes of inactivity and then wish to insert something before this entry that happens after 3 minutes of inactivity, you must *modify* the screen-lock timer's duration from 10 minutes to 7 minutes, because it is specified relative to the previous timer.

Contemplating a hypothetical for just a moment: We could make the Nix configuration use absolute timer durations and convert these to relative durations to pass them to xidlehook.  But this diverges from how xidlehook is normally used & would confuse users trying to move existing xidlehook configuration to NixOS.  Also, it opens up the question of how to merge cancellers.  If the Nth timer's action both undoes the previous timer's action and performs its own (as in upstream's xrandr-dimmer example) what happens when another timer is inserted between them?  One could imagine providing a merge-friendly interface that does stack unwinding, automatically adding each timer's canceller onto the next timer's action such that timers could be inserted at any point and still have everything chained correctly.  This is now mergable, but it is very different than the normal semantics of xidlehook.

Instead, I think it makes sense to treat one timer-list as one opaque value.  If two timer-lists are specified, this should raise an error that can be resolved by choosing one of them with mkForce.
