From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a `toInt` helper.
Date: Tue, 24 Nov 2015 10:55:37 +0000
Message-ID: <11242.c159228963@nixpkgs.nixlore.dev>
In-Reply-To: <11242@nixpkgs.nixlore.dev>
References: <11242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11242#issuecomment-159228963
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That function would be a lot more useful if it provided meaningful error handling. `toInt ''{ "foo" : "bar" }''`, for example, should probably not succeed.

Also, note that `toInt = builtins.fromJSON` would suffice in its current form; there's no need to bind and forward the `str` argument.
