From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] simp_le: 0.9.0 -> 0.16.0
Date: Wed, 23 Oct 2019 16:13:37 +0000
Message-ID: <71291.c545520968@nixpkgs.nixlore.dev>
In-Reply-To: <71291@nixpkgs.nixlore.dev>
References: <71291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71291#issuecomment-545520968
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, in our case, it's `requests` pulling in `certifi` - so basically, `requests` doesn't honor the system trust store, but use `certifi` (which is basically mirroring Mozilla's trust store).Changing `request`'s behaviour nixpkgs-wide should probably involve some discussion with upstream - but it seems some people outside NixOS are struggling with this behaviour: https://incognitjoe.github.io/adding-certs-to-requests.html

However, `requests` seems to [honor the `REQUESTS_CA_BUNDLE` environment variable](https://requests.kennethreitz.org/en/master/user/advanced/#ssl-cert-verification),) (or the undocumented `CURL_CA_BUNDLE`), so passing that environment variable to `simp_le` should work.
