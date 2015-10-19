From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taskserver: Export pki generator script
Date: Mon, 19 Oct 2015 21:33:29 +0000
Message-ID: <10251.c149353985@nixpkgs.nixlore.dev>
In-Reply-To: <10251@nixpkgs.nixlore.dev>
References: <10251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10251#issuecomment-149353985
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit will break other parts of taskserver like missing docs and manpages. I also don't like to use the provided `vars` file:

```
BITS=4096
EXPIRATION_DAYS=365
ORGANIZATION="Göteborg Bit Factory"
CN=localhost
COUNTRY=SE
STATE="Västra Götaland"
LOCALITY="Göteborg"
```

> The certificate and key generation scripts make assumptions that are guaranteed to be wrong for you. Specifically the generate.server script has a hard-coded CN entry that is not going to work. You need to edit the vars file.

@matthiasbeyer Let us fix taskserver together with #7771, okay?
