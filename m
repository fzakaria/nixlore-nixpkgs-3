From: "sorbits" <sorbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remind: Improve usage on macOS and Windows
Date: Fri, 06 Sep 2019 20:22:37 +0000
Message-ID: <67870.c529001235@nixpkgs.nixlore.dev>
In-Reply-To: <67870@nixpkgs.nixlore.dev>
References: <67870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67870#issuecomment-529001235
X-GitHub-Login: sorbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Might be better to just use that if it still applies.

Personally I much prefer the call to `substituteInPlace` because it’s a minimal change yet enough to remove the banner with delay, and given the nag function’s name (`rkrphgvba`) it’s unlikely to match something it shouldn’t.

> Also make sure to update `platforms` to include macOS as well.

Thanks, I hadn’t noticed this, as I had enabled unsupported platforms in my config (due to another package that didn’t support macOS).

Force-pushed a commit where platform is now set to `unix`.
