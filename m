From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] activation-script module: add environment.usrbinenv option
Date: Tue, 19 Jan 2016 21:15:00 +0000
Message-ID: <12481.c172989000@nixpkgs.nixlore.dev>
In-Reply-To: <12481@nixpkgs.nixlore.dev>
References: <12481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12481#issuecomment-172989000
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe an okay'ish compromise would be to add the option @nathan7 proposes, but to set it to `visible = false`, like the `binsh` option currently is?

That allows people who know what they're doing to do it, but at the same time we don't advertise this feature to random users who don't understand what it means, mess with the setting for fun, and then start filing bug reports because their system won't boot any more.

Personally, I think that adding the feature @nathan7 wants is fine because it adds very little complexity to our code. The changes are minuscule, really. So there seems no harm in having that option as long as it's unlikely that people abuse it. Making it invisible by default would accomplish that.
