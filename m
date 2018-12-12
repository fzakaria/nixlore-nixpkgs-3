From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Replace nscd caching with systemd-resolved
Date: Wed, 12 Dec 2018 13:52:42 +0000
Message-ID: <51911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51911
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Feature description
We now use `nscd` caching only for host lookups since https://github.com/NixOS/nixpkgs/pull/50316 was merged. However, we would want to get rid of any mentions of `nscd` caching as manual
cach invalidation is error prone.   We can use `systemd-resolved`, which is already loaded by default as an `nss_module` to do Host lookup caching for us instead, automatically invalidating based on `/etc/resolv.conf` and the TTLs given by the DNS records.

Once this is done, we can get rid of a lot of places in NixOS where we manually invalidate `nscd` caches, as `nscd` is then not used for caching anymore, but purely for delegating `nss` requests to the appropriate `nss_module`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51911
