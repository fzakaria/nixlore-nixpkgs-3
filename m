From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan: include curl plugin by default
Date: Sat, 28 Apr 2018 09:04:10 +0000
Message-ID: <39506.c385155236@nixpkgs.nixlore.dev>
In-Reply-To: <39506@nixpkgs.nixlore.dev>
References: <39506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39506#issuecomment-385155236
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that users can override curl's crypto backend using:

```nix
curl.override { gnutlsSupport = true; sslSupport = false; };
```

This happens in a few places in nixpkgs. I'm not sure how common this is in users configs. But it should be easy to detect using my proposed method.
