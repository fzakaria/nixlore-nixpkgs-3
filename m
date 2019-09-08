From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nc` doesnt' find system certificate store anymore
Date: Sun, 08 Sep 2019 20:03:21 +0000
Message-ID: <68286.c529236618@nixpkgs.nixlore.dev>
In-Reply-To: <68286@nixpkgs.nixlore.dev>
References: <68286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68286#issuecomment-529236618
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, having given it a closer look again - `2.9` and `3.0` are both equally broken.
There was a change made, where formerly there was the following in `apps/nc/netcat.c`:

```
[...]
12 #ifndef DEFAULT_CA_FILE
13 #define DEFAULT_CA_FILE "/etc/ssl/cert.pem"
14 #endif
[...]
```

Now, in `2.9` and `3.0` it was changed to simply pre-initialize using `tls_default_ca_cert_file()` from `tls/tls_config.c` which just returns a constant location of `/etc/ssl/cert.pem` so seems like there is no way override it through build config or macros anymore. That would likely mean we'd have to patch the default location from `tls_config.c`.
