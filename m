From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs-pdf-tools-0.80 fails to build
Date: Wed, 13 Jun 2018 08:40:20 +0000
Message-ID: <41916.c396861036@nixpkgs.nixlore.dev>
In-Reply-To: <41916@nixpkgs.nixlore.dev>
References: <41916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41916#issuecomment-396861036
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, this relates to this issue: https://github.com/politza/pdf-tools/issues/372 which was fixed end of April. Sadly, after the fix, there's been no new release. Maybe we just have to upgrade to HEAD of `pdf-tools`, then?

Edit: I can confirm that this works:

```
    (epkgs.pdf-tools.overrideAttrs (oldAttrs: oldAttrs // {
      src = fetchFromGitHub {
        owner = "politza";
        repo = "pdf-tools";
        rev = "60d12ce15220d594e8eb95f4d072e2710cddefe0";
        sha256 = "1s8zphbd7k1ifdlisy894cg4mrkiq1rl2qk8x10njp1i596hz1fm";
      };
    }))
```
