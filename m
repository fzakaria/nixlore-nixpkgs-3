From: "logantalley" <logantalley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RPostgres rPackage error
Date: Thu, 12 Aug 2021 17:10:45 +0000
Message-ID: <46208.c897814105@nixpkgs.nixlore.dev>
In-Reply-To: <46208@nixpkgs.nixlore.dev>
References: <46208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46208#issuecomment-897814105
X-GitHub-Login: logantalley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm Yes, my apologies. Running on NixOS 21.05. The command I used was:
`nix-shell r-test.nix`

r-test.nix contains the following:
```
with import <nixpkgs> {};

pkgs.mkShell {
  buildInputs = with pkgs; [
    R
    rPackages.glue
    rPackages.RPostgres 
  ];
}
```
