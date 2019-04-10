From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluentd: 1.2.3 -> 1.4.2
Date: Wed, 10 Apr 2019 09:33:35 +0000
Message-ID: <59234.c481616722@nixpkgs.nixlore.dev>
In-Reply-To: <59234@nixpkgs.nixlore.dev>
References: <59234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59234#issuecomment-481616722
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed it by passing the following to the `thrift` derivation:

```
buildFlags = [
  "--with-cppflags=\"-D_FORTIFY_SOURCE=0 -Wno-macro-redefined -Wno-shift-negative-value\""
];
```

Now ideally, this should be conditional on the build platform being darwin...
