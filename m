From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Git-flow missing runtime dependencies git and getopt
Date: Fri, 05 May 2017 06:47:06 +0000
Message-ID: <25487.c299394602@nixpkgs.nixlore.dev>
In-Reply-To: <25487@nixpkgs.nixlore.dev>
References: <25487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25487#issuecomment-299394602
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I think I got it now.

Replaced
```
  buildInputs = optionals (stdenv.isDarwin) [ pkgs.makeWrapper ];
```
with
```
  buildInputs = [ pkgs.makeWrapper ];
```

Replaced
```
  postInstall = optional (stdenv.isDarwin) ''
    wrapProgram $out/bin/git-flow \
      --set FLAGS_GETOPT_CMD ${pkgs.getopt}/bin/getopt
  '';
```
with
```
  postInstall = ''
    wrapProgram $out/bin/git-flow \
      --set FLAGS_GETOPT_CMD ${pkgs.getopt}/bin/getopt \
      --suffix PATH : ${pkgs.git}/bin
  '';
```

Now, one can use `git-flow` successfully. If the user wants `git` and use `git flow` instead of `git-flow`, (s)he needs to install `git`. Makes sense.

Any thoughts? I don't know why there were conditionings on `isDarwin`. Should I remove the conditioning or add `or isLinux`?
