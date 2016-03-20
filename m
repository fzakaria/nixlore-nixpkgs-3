From: "mitchty" <mitchty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide more assistance for users to find SSL certificates (the "unable to get local issuer certificate" problem)
Date: Sun, 20 Mar 2016 18:56:37 +0000
Message-ID: <3382.c198990799@nixpkgs.nixlore.dev>
In-Reply-To: <3382@nixpkgs.nixlore.dev>
References: <3382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3382#issuecomment-198990799
X-GitHub-Login: mitchty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My fix for git clone over https on OS X was to do the following:

```
git config --global http.sslcainfo ~/.nix-profile/etc/ca-bundle.crt
```

It is slightly annoying as it worked fine in February when cloning from https repos without the config change to git.
