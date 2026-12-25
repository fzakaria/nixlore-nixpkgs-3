From: "SKBotNL" <SKBotNL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: devenv
Date: Fri, 25 Dec 2026 12:13:51 +0000
Message-ID: <606560.c8065728095@nixpkgs.nixlore.dev>
In-Reply-To: <606560@nixpkgs.nixlore.dev>
References: <606560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606560#issuecomment-8065728095
X-GitHub-Login: SKBotNL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've ran into this issue too now. I have temporarily fixed it like this:
```nix
(devenv.override {
  # https://github.com/NixOS/nixpkgs/issues/606560
  nixVersions = pkgs.nixVersions // {
    nixComponents_git = pkgs.nixVersions.nixComponents_git.overrideScope (
      finalScope: prevScope: { libgit2 = pkgs.libgit2; }
    );
  };
})
```
