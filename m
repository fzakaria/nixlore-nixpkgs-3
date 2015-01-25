From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] socat: Update from 1.7.2.4 to 1.7.3.0, fixes a possible denial of service attack
Date: Sun, 25 Jan 2015 12:53:04 +0000
Message-ID: <5951.c71371435@nixpkgs.nixlore.dev>
In-Reply-To: <5951@nixpkgs.nixlore.dev>
References: <5951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5951#issuecomment-71371435
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Update**

Per Gerhard Rieger (author of socat): `with the "final changes" commit I made a mistake. EC_KEY is a type, not a define, so the key is even on Linux no longer loaded.`, so that to enable ECDHE, I've added 'enable-ecdhe.patch and updated commit.

To test ECDHE

#### Test 1: ECDHE-ECDSA-AES256-GCM-SHA384

```
# openssl ecparam -name secp521r1 -genkey -out priv.key
# chmod 0400 priv.key
# openssl req -x509 -sha256 -new -key priv.key -out my.site.org.crt -days 365 -subj "/C=CZ/ST=State/L=City/O=SITE.ORG/CN=my.site.org/emailAddress=me@email.org"

# client side connect
$ openssl s_client -connect 127.0.0.1:7443 -cipher ECDHE-ECDSA-AES256-GCM-SHA384
```

#### Test 2: ECDHE-RSA-AES256-GCM-SHA384

```
# openssl genrsa -out priv.key 4096
# chmod 0400 priv.key
# openssl req -x509 -sha256 -new -key priv.key -out my.site.org.crt -days 365 -subj "/C=CZ/ST=State/L=City/O=SITE.ORG/CN=my.site.org/emailAddress=me@email.org"

# client side connect
$ openssl s_client -connect 127.0.0.1:7443 -cipher ECDHE-RSA-AES256-GCM-SHA384
```

```
Kx-Au-Enc-Mac
Kx={key exchange}
Au={authentication}
Enc={symmetric encryption method}
Mac={message authentication code}
```
