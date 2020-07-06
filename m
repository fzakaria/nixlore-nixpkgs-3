From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.Plack: run some more tests
Date: Mon, 06 Jul 2020 18:22:33 +0000
Message-ID: <78587.r443310015@nixpkgs.nixlore.dev>
In-Reply-To: <78587@nixpkgs.nixlore.dev>
References: <78587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78587#pullrequestreview-443310015
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding the following makes tests pass on Darwin

```nix
  nativeBuildInputs = stdenv.lib.optional stdenv.isDarwin shortenPerlShebang;
  preCheck = stdenv.lib.optionalString stdenv.isDarwin ''
    shortenPerlShebang t/Plack-Middleware/cgi-bin/cgi_dir.cgi
  '';
```
