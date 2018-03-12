From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teamspeak_client is broken in master
Date: Mon, 12 Mar 2018 17:35:10 +0000
Message-ID: <36793.c372396660@nixpkgs.nixlore.dev>
In-Reply-To: <36793@nixpkgs.nixlore.dev>
References: <36793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36793#issuecomment-372396660
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a good answer, really, last time I had this problem I put together this kludge to show me what things I had installed using Qt :

```
for x in ~/.nix-profile/bin/*; do refs=$(nix-store -qR $x); printf "%s",$refs|grep -q qt && (echo $x; printf "%s",$refs|grep qt|sed 's/^/  /'); done |& tee qt.refs.log
```

You could try that or something similar and see if you have anything using qt 5.9 or something...  :/

Hopefully one could do something magic with `nix why-depends` but I didn't think of a good way last time this happened to me :).
