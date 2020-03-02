From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] https-dns-proxy: init at unstable-20200419
Date: Mon, 02 Mar 2020 12:54:32 +0000
Message-ID: <81365.c593387420@nixpkgs.nixlore.dev>
In-Reply-To: <81365@nixpkgs.nixlore.dev>
References: <81365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81365#issuecomment-593387420
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the new version. Now it does use `-4` by default, but it still doesn't work out of the box. :( However, if I switch provider to "google", it starts working.

Upon further investigation: `cloudflare-dns.com` has two IPv4 addresses: `104.16.248.249` and `104.16.249.249`. `104.16.248.249` one does not work for me:

```
> curl -H "Host: cloudflare-dns.com" https://104.16.248.249/dns-query -k -v                              ~
*   Trying 104.16.248.249:443...
* TCP_NODELAY set
* connect to 104.16.248.249 port 443 failed: Connection timed out
* Failed to connect to 104.16.248.249 port 443: Connection timed out
* Closing connection 0
curl: (28) Failed to connect to 104.16.248.249 port 443: Connection timed out
```

Turns out this IP is blocked by the Russian Federation government. :(

For `104.16.249.249`, I receive an (empty) response, which is normal, I suppose.

Previously, this PR used Google's `8.8.8.8` for determining DoH provider IP address, and it returns `104.16.249.249` and then `104.16.248.249`; so a "good" IP was used. Now, this PR uses Cloudflare's `1.1.1.1` for determining DoH provider's IP address, and it returns `104.16.248.249` and then `104.16.249.249`; so a "bad" IP is used.

I don't know what would be a proper solution here. The problem is strictly local, so it could be ignored; on the other hand, it's present for a large territory. Using `8.8.8.8` as a bootstrap DNS server works as a work-around, but it's probably a random effect that shouldn't be relied upon. Defaulting provider to `google` would make the service work out of the box, but I would rather see `cloudflare` as a default. The problem would be solved if the `https-dns-proxy` program somehow tried multiple IPs and used the one that works, but this doesn't look like a trivial enhancement, and is outside the scope of `nixpkgs`.
