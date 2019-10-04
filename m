From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Fri, 04 Oct 2019 18:42:30 +0000
Message-ID: <65041.c538515929@nixpkgs.nixlore.dev>
In-Reply-To: <65041@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#issuecomment-538515929
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vladmaraev -- I'm not clear on the details to debug your machine. I assume that [line 222](https://github.com/NixOS/nixpkgs/pull/65041/files#diff-84b29016f8c93846ea69f3885d709770R222), `platforms  = with lib.platforms; [ linux ] ++ lib.optionals (!cudaSupport) [ darwin ];`, would resolve your problem. [Line 219 is the `meta.description`](https://github.com/NixOS/nixpkgs/pull/65041/files#diff-84b29016f8c93846ea69f3885d709770R219), so it's possible you are on an older commit.

Can you try something like the following:
```
$ nix-shell \
  -I nixpkgs=/home/stites/git/nixpkgs \
  -p '(python37.withPackages (ps: [ps.pytorch]))' \
  --run 'python -c "import torch; print(torch.__version__); import platform; print(platform.platform())"'
```

On NixOS I get:
```
1.2.0
Linux-4.19.68-x86_64-with
```

While I think the likely scenario is a wrong `nixpkgs`, it's still curious that your derivation refuses to evaluate (since it should be building prior to this PR). Can you pass along your build details if this persists?
