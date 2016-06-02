From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: s3cmd does not work from nix-shell (even without --pure)
Date: Thu, 02 Jun 2016 16:12:24 +0000
Message-ID: <15933.c223341463@nixpkgs.nixlore.dev>
In-Reply-To: <15933@nixpkgs.nixlore.dev>
References: <15933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15933#issuecomment-223341463
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm. This appears to be because nix shell is setting SSL_CERT_FILE

```
[anders@gurney:~/devel/card-game]
$ env | grep SSL
[anders@gurney:~/devel/card-game]
$ nix-shell -p s3cmd

[nix-shell:~/devel/card-game]$ env | grep SSL
SSL_CERT_FILE=/no-cert-file.crt
```

I'm not sure why that's done in a non --pure shell
