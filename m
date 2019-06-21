From: "majewsky" <majewsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild switch` spends too much time checking ACME certs
Date: Fri, 21 Jun 2019 10:59:40 +0000
Message-ID: <62958.c504385735@nixpkgs.nixlore.dev>
In-Reply-To: <62958@nixpkgs.nixlore.dev>
References: <62958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62958#issuecomment-504385735
X-GitHub-Login: majewsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if we can drop that. however I think that will break the first time bootstrap of certs, so we'll have to find a way to get them started the first time you deploy the certificates.

Yes, that's the big issue. But I've just been thinking, and I have an idea how we could have our cake and eat it too. We could introduce a new set of services, e.g. `acme-ensure-$cert.service`, that is identical to `acme-$cert.service` except that the script starts with something like

```sh
test -f /path/to/cert.pem && exit 0
```

So this service would only call simp_le if a bootstrap is required. Then we could have `Wants=acme-ensure-*.service` on `nginx.service` and it would still be fast.

I don't know if this is actually feasible, esp. wrt the `acme-selfsigned-*` machinery, and I'm also not entirely sure if the extra complexity of introducing this extra set of services is worth it. It just crossed my mind and I figured it's good enough of an idea to put up for consideration.
