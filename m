From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhparams module: do not recursively remove all directories in the path
Date: Fri, 10 Mar 2017 15:40:12 +0000
Message-ID: <23661.c285701295@nixpkgs.nixlore.dev>
In-Reply-To: <23661@nixpkgs.nixlore.dev>
References: <23661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23661#issuecomment-285701295
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I was thinking of was an `enable` guard around the whole thing, so it'd be exactly as before just guarded by a boolean. So to use dhparams you'd set enable and specify which params to generate. So long as enable is toggled, it'd manage the state, but not otherwise. This is consistent with how most non-core modules work.

The exact mechanics of `dhparams-init` are not that interesting to me, but I for one get a little annoyed when I see stuff I didn't ask for pop up in my logs :) Anyway, if people feel that dhparams is "special" and needs to be on at all times, I'm happy to continue to nuke it locally instead.
