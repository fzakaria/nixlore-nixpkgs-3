From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switchboard crash when click on "Security & Privacy"
Date: Sun, 21 Apr 2019 23:30:58 +0000
Message-ID: <59984.c485290380@nixpkgs.nixlore.dev>
In-Reply-To: <59984@nixpkgs.nixlore.dev>
References: <59984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59984#issuecomment-485290380
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need to add
```
postInstall = ''
    ${glib.dev}/bin/glib-compile-schemas $out/share/glib-2.0/schemas
'';
```
to `lightlocker`.

Fix incoming.
