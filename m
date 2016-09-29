From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyopenssl: 16.0.0 -> 16.1.0
Date: Thu, 29 Sep 2016 06:53:38 +0000
Message-ID: <18836.c250385430@nixpkgs.nixlore.dev>
In-Reply-To: <18836@nixpkgs.nixlore.dev>
References: <18836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18836#issuecomment-250385430
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you disable that testcase on darwin

```
preCheck = stdenv.lib.optionalString stdenv.isDarwin ''
    sed -i 's/test_numeric_string_x509_name_entry/noop/' tests/hazmat/backends/test_openssl.py
'';
```
