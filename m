From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.zstd: init at 1.3.5.1
Date: Sun, 28 Oct 2018 23:27:27 +0000
Message-ID: <49339.c433752496@nixpkgs.nixlore.dev>
In-Reply-To: <49339@nixpkgs.nixlore.dev>
References: <49339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49339#issuecomment-433752496
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps it would make sense to use `zstd` already packaged in nixpkgs. Something along the lines of
```nix
{
setupPyBuildFlags = [
"--external"
"--include-dirs=${zstd}/include"
"--libraries=zstd"
"--library-dirs=${zstd}/lib"
];
}
```
