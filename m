From: "jmickelin" <jmickelin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zotero. Flaky build inputs due to hammering archive.org
Date: Thu, 31 Dec 2026 00:25:50 +0000
Message-ID: <609634.c8239273341@nixpkgs.nixlore.dev>
In-Reply-To: <609634@nixpkgs.nixlore.dev>
References: <609634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/609634#issuecomment-8239273341
X-GitHub-Login: jmickelin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231002550.mDmF5BIfUEJG4Pu78SioL-22X1elHQKcUCLsvKUyUdw@z>

Ah, I should mention that my system is currently running 26.05, but the configuration I'm trying to migrate to, currently blocked by this issue, is 26.11.

---

EDIT:

I managed to work around it, for now, by manually downloading the file with curl and a spoofed user-agent, then feeding that into `nix-prefetch-url`:

```bash
$ curl -H "User-Agent: foobar/2000" 'https://web.archive.org/web/20261107133341/https://firefox.settings.services.mozilla.com/v1/buckets/security-state/collections/onecrl/changeset?_expected=0' > out
$ nix-prefetch-url --name firefox-onecrl file://$(pwd)/out
path is '/nix/store/g2snc8hqrvqxx8bqpa5a0m1snp5l4lv9-firefox-onecrl'
1kkcra065mjfxrshjfvq13mklbzjv853jn1hm157c668qgcivikm
```
