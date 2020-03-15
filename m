From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cura: weird non-deterministic corruption of larger meshes
Date: Sun, 15 Mar 2020 16:42:20 +0000
Message-ID: <59901.c599234731@nixpkgs.nixlore.dev>
In-Reply-To: <59901@nixpkgs.nixlore.dev>
References: <59901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59901#issuecomment-599234731
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gebner Could you try whether the merged openblas update fixes this even when

```nix
  makeWrapperArgs = [
    # hacky workaround for https://github.com/NixOS/nixpkgs/issues/59901
    "--set OMP_NUM_THREADS 1"
  ];
```

is removed?
