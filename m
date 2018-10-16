From: "t184256" <t184256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Updating the < xonsh > shell
Date: Tue, 16 Oct 2018 11:39:46 +0000
Message-ID: <48531.c430204696@nixpkgs.nixlore.dev>
In-Reply-To: <48531@nixpkgs.nixlore.dev>
References: <48531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48531#issuecomment-430204696
X-GitHub-Login: t184256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.8.0 felt kind of a bumpy release for me, but at this point any upgrade is welcome, I guess.

Also, once we're on the topic, here are some erratic tricks I use for my xonsh 0.8.0 overlay to make it startup faster, maybe some of these could be useful in the upstream packaging:

```
    postInstall = ''
      site_packages=$(python -c "import site; print(site.__file__.rsplit('/', 2)[-2])")
      xonsh=$out/lib/$site_packages/site-packages/xonsh/
      install -D -m644 xonsh/parser_table.py xonsh/__amalgam__.py $xonsh
      install -D -m644 xonsh/completers/__amalgam__.py $xonsh/completers/
      install -D -m644 xonsh/history/__amalgam__.py $xonsh/history/
      install -D -m644 xonsh/prompt/__amalgam__.py $xonsh/prompt/
      python -m compileall $xonsh
      python -O -m compileall $xonsh
    '';
    postFixup = ''
      substituteInPlace $out/bin/.xonsh-wrapped --replace 'python3.6m' 'python3.6m -O'
    '';
```
