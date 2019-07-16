From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS config option to disable networking entirely
Date: Tue, 16 Jul 2019 20:08:41 +0000
Message-ID: <63541.c511966212@nixpkgs.nixlore.dev>
In-Reply-To: <63541@nixpkgs.nixlore.dev>
References: <63541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63541#issuecomment-511966212
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, I suppose so! I'm not sure whether it should be an assertion in general though. That commit helped me find services which were implied by something in my configuration but didn't make sense without a network, but maybe it's over-zealous.

Maybe in general it should work like this:

- `requires`/`bindsTo`/`requisite` indicate that if the referenced unit does not exist, this unit can't possibly work. So add `assertions` for those.
- `wants` indicates that some functionality might be missing without it, so add `warnings`.
- `wantedBy`/`requiredBy` mean that without the referenced unit, maybe this unit won't be started, I guess? But the admin could still start it manually, so I guess that's also `warnings`.
- Maybe `partOf` should be in the same category as `conflicts`: if the referenced unit doesn't exist, the directive has no effect, but the unit still works, so don't report it at all.
- `before`/`after` sometimes seems to be used as "_if_ that unit is started, then I need to be ordered relative to it, but I don't care otherwise." So maybe don't report missing references for those either?

Does that seem right?

If you'd like I can drop that commit from this PR and try putting the more general version together.
