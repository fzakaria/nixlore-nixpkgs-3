From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python says it cannot find SetupTools
Date: Mon, 22 May 2017 10:34:06 +0000
Message-ID: <25984.c303063017@nixpkgs.nixlore.dev>
In-Reply-To: <25984@nixpkgs.nixlore.dev>
References: <25984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25984#issuecomment-303063017
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh: Do you think it would be worth a try to have Python pick up libraries from $NIX_PROFILES? I think the current Python behaviour is highly un-intuitive. When something _is_ installable, either with systemPackages or nix-env, it's weird that it doesn't work. It trips people up.

I think the only people this could possible hurt is advanced users who mix wildly different python modules in their profiles _and_ forget to set/unset $NIX_PROFILES or create a special wrapper that purges impure environment variables for these special development environments. For ordinary use this should be fine. But we will never know unless we try.
