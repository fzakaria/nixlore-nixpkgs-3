From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchurl for private resources
Date: Sun, 17 Dec 2017 09:27:01 +0000
Message-ID: <32732.c352242637@nixpkgs.nixlore.dev>
In-Reply-To: <32732@nixpkgs.nixlore.dev>
References: <32732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32732#issuecomment-352242637
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A variant of that is to use curlOpts:

```
  myFetcher = url: sha256: fetchurl {
    inherit url sha256;
    curlOpts = "--netrc-file /etc/nix/netrc";
  };
```

while also having ```nix.sandboxPaths = [ "/etc/nix/netrc" ]``` in configuration.nix. (I use that at $DAYJOB.)
