From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: Make it overridable using `callPackage`
Date: Mon, 12 Aug 2019 16:51:21 +0000
Message-ID: <66503.c520505033@nixpkgs.nixlore.dev>
In-Reply-To: <66503@nixpkgs.nixlore.dev>
References: <66503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66503#issuecomment-520505033
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I have in there:

```
This provides a workaround for #66499, because this way
https://github.com/NixOS/nixpkgs/issues/66499#issuecomment-520277782

    self: super: {
      fetchurl = super.fetchurl.override (old: {
        curl = old.curl.override {
          gssSupport = false;
          # ...
        };
      });
    }

works as expected.
```

Happy to elaborate more if given some hints what to elaborate on.
