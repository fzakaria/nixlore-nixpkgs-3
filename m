From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: Force `doCheck` to be false when we are cross compiling
Date: Mon, 08 Jan 2018 12:41:49 +0000
Message-ID: <33603.c355956473@nixpkgs.nixlore.dev>
In-Reply-To: <33603@nixpkgs.nixlore.dev>
References: <33603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33603#issuecomment-355956473
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Generally LGTM!

Few notes:

Could you add a note documenting this behavior? Especially important since the behavior won't be what one expects from looking at the expression.

Actually, on that:
Is there a good way to inject a single line warning about this (in the build log, not an evaluation message)? Something like replacing checkPhase with "echo skipping tests in cross-build"? This way it's always clear something intercepted so that no one is left wondering why tests aren't running.
Will require rebuild for impacted cross derivations but that seems a small cost for long-term sanity.

Also: probably should extend this to cover the installcheck phase (doInstallCheck) as well?

Finally, we don't need it yet AFAIK but while brainstorming on it it may make sense to add a doCrossCheck or dontDisableCheckOnCross to override.  Don't see any reason to add it until it's needed, though.
