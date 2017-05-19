From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser: restart doesn't work
Date: Fri, 19 May 2017 09:25:22 +0000
Message-ID: <25832.c302654471@nixpkgs.nixlore.dev>
In-Reply-To: <25832@nixpkgs.nixlore.dev>
References: <25832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25832#issuecomment-302654471
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose its broken by
```
  postFixup = ''
    wrapQtProgram $out/bin/qutebrowser \
      ${lib.optionalString withWebEngineDefault ''--add-flags "--backend webengine"''}
  '';
```
@abbradar my suggestion is that `wrapProgram` not just uses `exec -a` by default but also always sets an env variable, e.g.,  `NIX_PROGRAM_NAME`. Then we can patch our scripts to set `sys.argv0]` to that env variable. See https://github.com/NixOS/nixpkgs/issues/24525
