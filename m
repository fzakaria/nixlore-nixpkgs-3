From: "Gomez" <Gomez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package fhem (home automation server)
Date: Sun, 03 Jul 2016 17:05:51 +0000
Message-ID: <16675.c230163675@nixpkgs.nixlore.dev>
In-Reply-To: <16675@nixpkgs.nixlore.dev>
References: <16675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16675#issuecomment-230163675
X-GitHub-Login: Gomez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solved it:

```
postFixup = ''
        wrapProgram "$out"/fhem/fhem.pl \
                --set PERL5LIB "$out/lib/perl5/site_perl:${with perlPackages; stdenv.lib.makePerlPath [
                JSON DeviceSerialPort
                ]}"
  '';
```

thx @bjornfor !
