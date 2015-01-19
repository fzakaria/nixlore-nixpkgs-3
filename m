From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't download cache info from cache.nixos.org
Date: Mon, 19 Jan 2015 10:57:19 +0000
Message-ID: <5349.c70476206@nixpkgs.nixlore.dev>
In-Reply-To: <5349@nixpkgs.nixlore.dev>
References: <5349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5349#issuecomment-70476206
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I'm having the same issue after I upgraded Nix to 1.9pre4020_f6716e9. I get the following error messages:

```
could not download ‘https://cache.nixos.org/nix-cache-info’ (Curl error 60)
could not download ‘https://hydra.nixos.org/nix-cache-info’ (Curl error 60)
```

with the following `nix.conf`:

```
binary-caches = https://cache.nixos.org/ https://hydra.nixos.org/
```

I'm running Nix in single user mode on openSuse, which doesn't seem to offer ca-certs in any of the expected locations. In fact `locate '*.crt'` did not show any globally installed certificate collection.

I was able to work around the issue as follows:

```
$ nix-env -i cacert
$ CURL_CA_BUNDLE="$HOME/.nix-profile/etc/ca-bundle.crt" nix-env -i hello
```

Is that the recommended way of dealing with this issue, or is there a better fix? Specifically, why doesn't Curl just depend on `cacert`?

@gfxmonk as I understand your last comment this issue was resolved for you so that you didn't have to explicitly specify `CURL_CA_BUNDLE` anymore, is that correct?
