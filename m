From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSL certificate issues on unstable/19.09
Date: Fri, 22 Mar 2019 00:01:39 +0000
Message-ID: <57467.c475447512@nixpkgs.nixlore.dev>
In-Reply-To: <57467@nixpkgs.nixlore.dev>
References: <57467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57467#issuecomment-475447512
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I believe I have fixed the cause of the problem by running the following:

```
# NIX_SSL_CERT_FILE=/root/cacert.pem nixos-rebuild switch --upgrade --repair
```

There were several paths that ended up being repaired, and now `nix-channel` and other commands work again without the env var set, so I think we can chalk this up to store corruption.
