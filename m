From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: container with privateNetwork fails to start if name is too long
Date: Fri, 16 Apr 2021 07:23:02 +0000
Message-ID: <38509.c820974050@nixpkgs.nixlore.dev>
In-Reply-To: <38509@nixpkgs.nixlore.dev>
References: <38509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38509#issuecomment-820974050
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you are really against reverting, I think merging a toggle in the interim as a bypass or something of the sort would be OK and give time to deal with a more proper fix.

On a handwavy level, what should be done at build/runtime (or both) is an interesting question, but I think it's a good idea to start checking things at build time, impurely derived at the top level, and then purified by passing as function parameters - because this allows you to control things.

Not to predicate fixing it on a bigger project - but the proper fix sounds like it might be worth a bigger project and PR. Maybe related to the `system`/`systemVersion` (or what was it called?) parameter. - but I don't really know my way around that. Discussion of the proper fix should probably be moved to another issue/pr.

I'm pretty bogged down in fixing my preexisting problems. x)
