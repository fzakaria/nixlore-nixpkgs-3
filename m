From: "sirn" <sirn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aria2: enable building for darwin
Date: Tue, 31 May 2016 21:15:39 +0000
Message-ID: <15029.c222823201@nixpkgs.nixlore.dev>
In-Reply-To: <15029@nixpkgs.nixlore.dev>
References: <15029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15029#issuecomment-222823201
X-GitHub-Login: sirn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm OK, I finally manage to scope down the issue even further and this seems to be problem with `Security.framework` itself. I created this reduced test case that did SSL handshake and exit:

https://gist.github.com/sirn/34dd38ff44201bc688486d2c45241e35 

There are two files:
- `DarwinSecurityHandshake.c` which roughly replicates where the error occurred in aria2c
- `DarwinSecurityCerts.c` which replicates how Go retrieve SSL certs from keychain when `CGO_ENABLED` was turned on (somewhat related, was also debugging why `go get` weren't working)

Outside of `nix-shell`:

``` shell
$ clang -framework Security -framework CoreFoundation -o DarwinSecurityHandshake DarwinSecurityHandshake.c
$ clang -framework Security -framework CoreFoundation -o DarwinSecurityCerts DarwinSecurityCerts.c
$ ./DarwinSecurityHandshake
SSL handshake OK
$ ./DarwinSecurityCerts
SSL certificates available: 195
```

Then inside of `nix-shell -p darwin.apple_sdk.frameworks.Security -p clang`:

``` shell
$ clang -framework Security -framework CoreFoundation -o DarwinSecurityHandshake DarwinSecurityHandshake.c
$ clang -framework Security -framework CoreFoundation -o DarwinSecurityCerts DarwinSecurityCerts.c
$ ./DarwinSecurityHandshake
SSL handshake error: -9808
$ ./DarwinSecurityCerts
SSL certificate retrieve error: -67674
```

`-9808` is `errSSLBadCert`, and `-67674` is `errSecMDSError` ("A Module Directory Service error has occurred"). However, as a last resort, I did this inside nix-shell:

``` shell
$ sudo ./DarwinSecurityHandshake
SSL handshake OK
$ sudo ./DarwinSecurityCerts
SSL certificates available: 193
```

Not sure if this issue were noted somewhere. Maybe I should create a separate issue for this? (Since this seems to be what broke SSL in Go packages too).
