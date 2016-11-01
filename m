From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.servant_0_9: fix compilation issue #19819
Date: Tue, 01 Nov 2016 23:37:51 +0000
Message-ID: <20068.c257731411@nixpkgs.nixlore.dev>
In-Reply-To: <20068@nixpkgs.nixlore.dev>
References: <20068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20068#issuecomment-257731411
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't managed to compile `http-api-data_0.3` with QuickCheck > 2.9 so I simply `dontCheck` it to manage a successful compilation. I have tried the following:

```
http-api-data_0_3_2 = super.http-api-data_0_3_2.override {QuickCheck = self.QuickCheck_2_9_2;};
```

or 

```
 http-api-data_0_3_2 = (dontCheck super.http-api-data_0_3_2).overrideScope (self: super: {
    QuickCheck = self.QuickCheck_2_9_2;
 });
```

without success.

For some reason it goes as far as rebuilding `vector` which is then failing its test suite.

PS: I don't clearly understand the difference between `override` and `overrideScope`.
