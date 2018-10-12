From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.5.1 -> 1.5.2
Date: Fri, 12 Oct 2018 12:46:12 +0000
Message-ID: <48128.c429313268@nixpkgs.nixlore.dev>
In-Reply-To: <48128@nixpkgs.nixlore.dev>
References: <48128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48128#issuecomment-429313268
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is [a previous occurrence](https://github.com/NixOS/nixpkgs/pull/26920) of the same issue.

If subdirs _vendor_ and _integrations_ are not necessary to the build process, then you can do:
```nix
  src = fetchFromGitHub {
    owner = "go-gitea";
    repo = "gitea";
    rev = "v${version}";
    sha256 = "<hash>";
    extraPostFetch = "rm -rf $out/integrations && rm -rf $out/vendor";
  };
```
