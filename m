From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atheme: init at 7.2.10-r2
Date: Wed, 16 Oct 2019 22:36:56 +0000
Message-ID: <71247.c542919711@nixpkgs.nixlore.dev>
In-Reply-To: <71247@nixpkgs.nixlore.dev>
References: <71247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71247#issuecomment-542919711
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ results/atheme/bin/ecdsakeygen 
I'm sorry, you didn't compile Atheme with OpenSSL support.
```

should actually look somewhat like this

```
$ ./ecdsakeygen 
Keypair:
    Private-Key: (256 bit)
    priv:
        1f:9c:54:43:5c:45:e1:8d:93:e0:df:e0:a3:7e:9f:
        41:d6:dd:41:4d:a6:ff:fa:be:41:18:8e:02:46:c9:
        03:c0
    pub:
        02:aa:31:c4:4d:10:c5:ff:67:33:cf:40:ce:71:f2:
        f0:2a:bb:88:88:9f:49:a7:e1:25:15:20:0b:21:68:
        43:2c:6f
    ASN1 OID: prime256v1
    NIST CURVE: P-256
Private key:
-----BEGIN EC PRIVATE KEY-----
MFcCAQEEIB+cVENcReGNk+Df4KN+n0HW3UFNpv/6vkEYjgJGyQPAoAoGCCqGSM49
AwEHoSQDIgACqjHETRDF/2czz0DOcfLwKruIiJ9Jp+ElFSALIWhDLG8=
-----END EC PRIVATE KEY-----
Public key (atheme format):
AqoxxE0Qxf9nM89AznHy8Cq7iIifSafhJRUgCyFoQyxv
```

Guess you need to add OpenSSL to build inputs.
