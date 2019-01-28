From: "hsenag" <hsenag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darcs build failure after recent haskell update
Date: Mon, 28 Jan 2019 07:42:14 +0000
Message-ID: <53433.c458026410@nixpkgs.nixlore.dev>
In-Reply-To: <53433@nixpkgs.nixlore.dev>
References: <53433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53433#issuecomment-458026410
X-GitHub-Login: hsenag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I know what's going on with the darcs.1 problem now, thanks to separate hints from Ben Franksen and @hvr.

The sed you are using to jailbreak the base dependency is faulty because it depends on a comma at the end of the line. So the base dependecy for the darcs executable isn't getting bumped. Because there's an 'executable' flag that can disable the executable, and the flag is automatic, it was just getting turned off instead of dependency resolution failing, and then the build doesn't work properly (not sure exactly why).

So I think if you just pick up 2.14.2 all will be fine for now as it supports base 4.12 without any jailbreaking. For our next release we should make that flag "manual" so it can't get turned off by accident, and also check that building actually works with the flag off.
