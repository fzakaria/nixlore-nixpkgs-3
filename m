From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: expose pepperFlash version option
Date: Thu, 10 Oct 2019 13:07:31 +0000
Message-ID: <68148.c540569526@nixpkgs.nixlore.dev>
In-Reply-To: <68148@nixpkgs.nixlore.dev>
References: <68148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68148#issuecomment-540569526
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't have a use-case for anything but latest Flash (although, heaven's defend them, someone might e.g. for development).

That's my point exactly. If you were to update your own flashplayer, it should be done in a way that your whole system profits, not just chromium. Hence, the flash should go through pkgs, so that it can be updated via regular packageOverride.

> As to joining them into a single derivation - how would that work?

I'm envisioning a single `version` attribute, that would control both npapi and ppapi flash, since, as you say, both versions are simultaneously released by adobe. Two separate hashes, yes. Ideally, it would come with an update script, writing version info to a `json` file, and/or be able to be updated by bot.
That said, it should still be two separate derviations (since FF doesn't care about ppapi and vice versa), but we should maximise the chances of somebody updating npapi also updating ppapi.

> Moving the ppapi one to a simple top-level derivation, however, makes complete sense to me. Should we do that?

I'd say: go for it. We can still do something about npapi later.
