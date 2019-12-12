From: "aisamu" <aisamu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide more assistance for users to find SSL certificates (the "unable to get local issuer certificate" problem)
Date: Thu, 12 Dec 2019 11:50:18 +0000
Message-ID: <3382.c564975143@nixpkgs.nixlore.dev>
In-Reply-To: <3382@nixpkgs.nixlore.dev>
References: <3382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3382#issuecomment-564975143
X-GitHub-Login: aisamu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into this on OSX (10.14.6) as well, the fix was an adjustment of @mitchty's  https://github.com/NixOS/nixpkgs/issues/3382#issuecomment-198990799

```
git config --global http.sslcainfo ~/.nix-profile/etc/ssl/certs/ca-bundle.crt
```
