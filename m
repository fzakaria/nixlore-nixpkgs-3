From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] suricata: 4.1.4 -> 4.1.5
Date: Tue, 15 Oct 2019 11:59:34 +0000
Message-ID: <70801.r301849852@nixpkgs.nixlore.dev>
In-Reply-To: <70801@nixpkgs.nixlore.dev>
References: <70801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70801#pullrequestreview-301849852
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fact, don't merge yet. I'm noticing a few problems with finding some dependencies. It was already there in v4.1.4 but still. I'll try and fix the first two:

```
checking for LZ4F_createCompressionContext in -llz4... no

  Compressed pcap logging is not available without liblz4.
  If you want to enable compression, you need to install it.
```

And on amd64 even though we pass `--with-libhs-includes` and `--with-libhs-libraries` 

```
checking for libhs... no
checking hs.h usability... no
checking hs.h presence... no
checking for hs.h... no
[...]
Hyperscan support:                       no
```

---
Also missing some python deps for `suricata-update` but this one is maybe less of an issue

```
checking for ./suricata-update/setup.py... yes

    Warning: suricata-update will not be installed as the
        depedency python-yaml is not installed.
```
