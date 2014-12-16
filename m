From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't download cache info from cache.nixos.org
Date: Tue, 16 Dec 2014 11:04:33 +0000
Message-ID: <5349.c67143572@nixpkgs.nixlore.dev>
In-Reply-To: <5349@nixpkgs.nixlore.dev>
References: <5349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5349#issuecomment-67143572
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have now updated my channel as well (nix-env --upgrade '*'), so now I'm using nix 1.8. I see the same issue - i.e `nix-prefetch-url` still fails with the same error.

`nix-prefetch-url` points to a store path under `****-nix-1.8`, so I don't think there's anything out of date here:

```
$ ls -l (which nix-prefetch-url)
lrwxrwxrwx 1 tim tim 72 Jan  1  1970 /home/tim/.nix-profile/bin/nix-prefetch-url -> /nix/store/2v5ck8fgz2m38l9fg6m9d4x0afsydfk6-nix-1.8/bin/nix-prefetch-url*

$ ls -l /etc/ssl/certs/ca-bundle.crt
lrwxrwxrwx 1 root root 49 Dec 15 17:38 /etc/ssl/certs/ca-bundle.crt -> /etc/pki/ca-trust/extracted/pem/tls-ca-bundle.pem
```

Is there any debugging I can do to see what paths it's trying, or why it's not using the above system path?
