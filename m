From: "msm-code" <msm-code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ursadb: init at v1.2.0
Date: Thu, 02 Apr 2020 17:40:00 +0000
Message-ID: <83905.c607991837@nixpkgs.nixlore.dev>
In-Reply-To: <83905@nixpkgs.nixlore.dev>
References: <83905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83905#issuecomment-607991837
X-GitHub-Login: msm-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

thanks for input, If I knew anyone will test it I'd add more detailed instructions .

Looks like you've addded one parameter too much (if you want to specify the bind address you can do it like `tcp://127.0.0.1:9281` - the error message could've been clearer i guess).

```
msm@scourge ~/P/nixpkgs> nix-build -A ursadb
/nix/store/8xlnxlm8q8y5bilzwkxviaxzi8cgya1h-ursadb
msm@scourge ~/P/nixpkgs> ./result/bin/ursadb_new /tmp/ursa/test.db
msm@scourge ~/P/nixpkgs> ./result/bin/ursadb /tmp/ursa/test.db
```

And there should be a process listening on `:9281` (default bind address)

I use https://github.com/CERT-Polska/ursadb-cli and https://github.com/CERT-Polska/mquery for testing (and on production), though they're not on nixpkgs (yet?).
