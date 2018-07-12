From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warning about inetutils vs net-tools ifconfig behaving differently
Date: Thu, 12 Jul 2018 15:11:28 +0000
Message-ID: <43105.c404546637@nixpkgs.nixlore.dev>
In-Reply-To: <43105@nixpkgs.nixlore.dev>
References: <43105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43105#issuecomment-404546637
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main reason for that alias was to make sure everything still works on Darwin (inetutils can be built on Darwin while nettools cannot). I think it might be best to just add unixtools.ifconfig in this case & report to mininet that it is incompatible with inetutils' ifconfig program.

```
makeWrapper ${pyEnv}/bin/mn $out/bin/mn \
       --prefix PATH : "${pkgs.unixtools.ifconfig}/bin:${pkgs.telnet}/bin:${pkgs.which}/bin"
```

I'm not sure if it's a good idea to rely on ifconfig existing (although on NixOS it will).
