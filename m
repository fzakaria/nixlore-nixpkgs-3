From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchurl for private resources
Date: Sun, 17 Dec 2017 18:13:02 +0000
Message-ID: <32732.c352274384@nixpkgs.nixlore.dev>
In-Reply-To: <32732@nixpkgs.nixlore.dev>
References: <32732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32732#issuecomment-352274384
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yay! That is working mighty well! :D Thanks for the suggestion.

I have overridden fetchurl with the fetchurl that uses netrc like this:

```
     packageOverrides = pkgs: rec {
        fetchurlPrivate = opts: pkgs.fetchurl (opts // {
          curlOpts = "${pkgs.lib.optionalString (opts ? curlOpts) "${opts.curlOpts}"} --netrc-file /etc/nix/netrc";
        });
        fetchurl = fetchurlPrivate;
      };
```
And have the following in `nix.conf`:
```
build-sandbox-paths = /etc/nix/netrc
netrc-file = /etc/nix/netrc
```

I feel like something like this should be documented on the wiki. A new wiki-page with in-company usage information might be in order. Agreed?
