From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skypeforlinux: 8.58.0.93 -> 8.59.0.77
Date: Wed, 29 Apr 2020 01:23:45 +0000
Message-ID: <86256.r402316103@nixpkgs.nixlore.dev>
In-Reply-To: <86256@nixpkgs.nixlore.dev>
References: <86256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86256#pullrequestreview-402316103
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Unless there is a good reason not to, I would prioritize the `mirror.cs.uchicago.edu` mirror over the `web.archive.org` as it is much faster (factor 30x at least).

I tested that all mirrors are able to equally retrieve the deb bundle and resolve to the same sha:

```bash
$ version="8.59.0.77"

$ nix-prefetch-url "https://repo.skype.com/deb/pool/main/s/skypeforlinux/skypeforlinux_${version}_amd64.deb"
[77.1 MiB DL]
path is '/nix/store/94v5ixlpdnbsrw3m5s7y5m7mwycv9wpg-skypeforlinux_8.59.0.77_amd64.deb'
1cnlwlp84942ywji3x60zvhijavazdxfym3rfzq3ysky28b6mn6i

$ nix-prefetch-url "https://web.archive.org/web/https://repo.skype.com/deb/pool/main/s/skypeforlinux/skypeforlinux_${version}_amd64.deb"
[77.1 MiB DL]
path is '/nix/store/94v5ixlpdnbsrw3m5s7y5m7mwycv9wpg-skypeforlinux_8.59.0.77_amd64.deb'
1cnlwlp84942ywji3x60zvhijavazdxfym3rfzq3ysky28b6mn6i

$ nix-prefetch-url "https://mirror.cs.uchicago.edu/skype/pool/main/s/skypeforlinux/skypeforlinux_${version}_amd64.deb"[77.1 MiB DL]
path is '/nix/store/94v5ixlpdnbsrw3m5s7y5m7mwycv9wpg-skypeforlinux_8.59.0.77_amd64.deb'
1cnlwlp84942ywji3x60zvhijavazdxfym3rfzq3ysky28b6mn6i
```

Binary still to be tested.
