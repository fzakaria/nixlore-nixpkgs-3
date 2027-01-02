From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.spx: link against zlib
Date: Sat, 02 Jan 2027 07:07:46 +0000
Message-ID: <610463.c8301449327@nixpkgs.nixlore.dev>
In-Reply-To: <610463@nixpkgs.nixlore.dev>
References: <610463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610463#issuecomment-8301449327
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@piotrkwiecinski do you think we should enable the tests? That would've found this problem.

We could do
```
doCheck = true;

# Expects the source directory to be named "php-spx"
preCheck = ''
  rm tests/spx_custom_metadata.phpt
'';
```

That runs 45 tests on my `x86_64-linux` laptop, and they all pass with this PR.
