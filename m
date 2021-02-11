From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME renewals fail due to DNS being unavailable during switch
Date: Thu, 11 Feb 2021 08:54:08 +0000
Message-ID: <85794.c777288096@nixpkgs.nixlore.dev>
In-Reply-To: <85794@nixpkgs.nixlore.dev>
References: <85794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85794#issuecomment-777288096
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switching to a socket-activated DNS helps but does not eliminate errors in the acme units entirely.
Another failure mode is

```
compute2.......................> Feb 11 09:08:24 compute2 acme-example.com-start[26893]: 2021/02/11 09:08:24 Could not create client: get directory at 'https://acme-v02.api.letsencrypt.org/directory': Get "https://acme-v02.api.letsencrypt.org/directory": net/http: timeout awaiting response headers
```

which makes me wonder whether this unit should retry itself. Perhaps not, because of letsencrypt's rate limits. It runs on a systemd timer anyway.

So perhaps the solution is to avoid running the acme client during switch whenever possible.

On way we might do that is to duplicate the service unit, run the otherwise unmodified unit on a timer only and change the new unit to run during activation only and short-circuit when a certificate is already present.
