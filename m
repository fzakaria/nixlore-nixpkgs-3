From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Thu, 24 Dec 2026 15:11:34 +0000
Message-ID: <552103.c8037420175@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-8037420175
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One more catch for the provisionoing script:
> 
> I've had it poll for the stalwart server to be alive, but it got itself ratelimited and thus banned and then continued polling and then just never recovered.

For this, it might make sense to hard-apply a rate-limiting configuration that ensures, `127.0.0.1`/`::1` is never rate-limited…
- can this have negative consequences (e.g. accidentally not having a rate-limit when the requests arrive from a reverse-proxy which doesn't set the remote IP but instead uses a loopback address)?
- this would require some additional logic in the Lua script building the NDJSON plan to ensure, nothing in the `provision` config conflicts with this
- is this something, that should potentially be solved upstream? I believe this would be the most reasonable solution.
