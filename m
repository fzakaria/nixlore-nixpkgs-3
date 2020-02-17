From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riot-web: add config overrides for privacy
Date: Mon, 17 Feb 2020 17:44:15 +0000
Message-ID: <80364.r359894903@nixpkgs.nixlore.dev>
In-Reply-To: <80364@nixpkgs.nixlore.dev>
References: <80364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80364#pullrequestreview-359894903
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Nice, I didn't know you could merge JSON like that with `jq`. I tested with

    nix build -f. riot-web --arg overlays '[ (self: super: { riot-web = super.riot-web.override { conf = { disable_guests = true; }; }; })]'

and the generate configuration looks correct.

Reviewed-by: rnhmjoj <rnhmjoj@users.noreply.github.com>
