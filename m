From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.CacheKyotoTycoon: init at 0.16
Date: Mon, 11 Nov 2019 12:19:04 +0000
Message-ID: <73204.c552422462@nixpkgs.nixlore.dev>
In-Reply-To: <73204@nixpkgs.nixlore.dev>
References: <73204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73204#issuecomment-552422462
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested Furl with:
```
nix-shell -p 'perl.withPackages(p: [p.Furl p.IOSocketSSL])' --run "perl -MFurl -e 'print Furl->new->get(qq(https://nixos.org/))->status_line'"
200 OK⏎
```
