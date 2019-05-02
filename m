From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdenlive: can't find frei0r-plugins (and other missing dependencies)
Date: Thu, 02 May 2019 22:06:00 +0000
Message-ID: <29614.c488849325@nixpkgs.nixlore.dev>
In-Reply-To: <29614@nixpkgs.nixlore.dev>
References: <29614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29614#issuecomment-488849325
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You would need to add something similar to the kdenlive expression. Something like this:

```nix
  postInstall = ''
    wrapProgram $out/bin/kdenlive --prefix FREI0R_PATH : ${frei0r}/lib/frei0r-1
  '';
```
