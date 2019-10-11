From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Scylladb: fix build under sandboxing
Date: Fri, 11 Oct 2019 17:26:35 +0000
Message-ID: <70576.c541153110@nixpkgs.nixlore.dev>
In-Reply-To: <70576@nixpkgs.nixlore.dev>
References: <70576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70576#issuecomment-541153110
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, that's like setting cores to 1.  Anyway, the main problem I see ATM is that the output is around 18 GiB, and we can't have that on the binary cache, meaning I'll disable it on Hydra as there's little point when it can't "succeed".

Perhaps almost all of the content is useless? (e.g. I see >10G in `build/release/tests/`)  We have a hard-limit of 2G.  This part is probably an overkill and messy anyway:
```nix
{
  installPhase = ''
    mkdir $out
    cp -r * $out/
  '';
}
```
