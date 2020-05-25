From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmapi: init at 0.0.11
Date: Mon, 25 May 2020 11:56:31 +0000
Message-ID: <85898.c633536194@nixpkgs.nixlore.dev>
In-Reply-To: <85898@nixpkgs.nixlore.dev>
References: <85898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85898#issuecomment-633536194
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Enteee, personally, I like this PR much more then yours - it's just so much cleaner and regular. I think I've sort of understood now what was your motivation behind the IFD thing, it's just that I didn't catch initially that you tried to push Nix support upstream at https://github.com/juruen/rmapi/pull/78 .

Never the less, I'm still a bit puzzled - almost every Go app that we ship doesn't include `default.nix`, `shell.nix` and all of those files, and most people seem happy about it. Even packages which do have these files and naturally are maintained both upstream and downstream by Nixpkgs contributors, are not packaged using IFD hooks such as you want to apply in #74657. Examples: https://github.com/NixOS/nixpkgs/search?q=maintainers.mic92&unscoped_q=maintainers.mic92

I think you'll like the yet unstable feature flakes - https://github.com/NixOS/rfcs/pull/49 . When it'll stabilized, it'll be possible to do cool stuff like you tried in #74657 with less workarounds.
