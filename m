From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SSL_CERT_FILE should be in systemd.globalEnvironment (See #8247 instead)
Date: Wed, 24 Jun 2015 14:21:06 +0000
Message-ID: <8486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8486
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any service that uses SSL will need this variable.
A look to the current usage shows that SSL_CERT_FILE is indeed imported in some service files, but not correctly defined ([search for environment.SSL_CERT_FILE](https://github.com/NixOS/nixpkgs/search?q="environment.SSL_CERT_FILE")).

One would expect 

``` nix
{
    # ...
    environment = {
      inherit (config.environment.variables) SSL_CERT_FILE;
    };
}
```

instead of `{ environment.SSL_CERT_FILE = "/etc/ssl/certs/ca-bundle.crt"; }`.

currently, the only environment variable in globalEnvironment is TZDIR. It seems to me that SSL_CERT_FILE is just as "global" as TZDIR.

I am ready to submit a pull-request if this sounds acceptable.

[EDIT] s/TZ_DATA/TZDIR/

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8486
