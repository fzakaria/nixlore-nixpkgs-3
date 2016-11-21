From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse service: Make url_preview_enabled optional
Date: Mon, 21 Nov 2016 21:11:07 +0000
Message-ID: <20609.c262068255@nixpkgs.nixlore.dev>
In-Reply-To: <20609@nixpkgs.nixlore.dev>
References: <20609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20609#issuecomment-262068255
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ralith [there are no defaults](https://github.com/matrix-org/synapse/blob/9bba6ebaa903a81cd94fada114aa71e20b685adb/synapse/config/repository.py#L158-L159) for `url_preview_ip_range_blacklist` (nor the others as far as I can tell).

I agree with you though.  I noticed that `synapse` will [refuse to start](https://github.com/matrix-org/synapse/blob/9bba6ebaa903a81cd94fada114aa71e20b685adb/synapse/config/repository.py#L92-L101) if you have `url_preview_enabled` but no `url_preview_ip_range_blacklist` - do you think it's better to let `synapse` throw an error, or to set our own default value of `url_preview_ip_range_blacklist`?

According to the README:
> At the very least we recommend that your loopback and RFC1918 IP addresses are blacklisted.

I guess I'll ask in Matrix HQ / matrix-dev what a reasonable default would be.  Both of these options require changes to this PR though, so probably don't merge this yet.
