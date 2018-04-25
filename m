From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enrich PATH of networkmanager dispatcher
Date: Wed, 25 Apr 2018 07:25:35 +0000
Message-ID: <39468.c384186600@nixpkgs.nixlore.dev>
In-Reply-To: <39468@nixpkgs.nixlore.dev>
References: <39468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39468#issuecomment-384186600
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I use this
```
    dispatcherScripts = [
      {
        source = hookUp;
        type = "up";
      }
      {
        source = hookDown;
        type = "down";
      }
    ];
```
with hookUp = ./myHook.sh since source. I don't mind copy/pasting 4/5 lines hooks and modifying them but as they grow in size it's a bother. I suppose I could rewrite them with
hook.sh:
```
IP=${IP:-ip}
$IP route add .....
```
and then do
```
    dispatcherScripts = [
      {
        source = writeScript hook.sh ''IP=${pkgs.iproute}/bin/ip'' + builtins.readfile ./raw_hook.sh;
        type = "up";
      }
    ];
```
but it seems convoluted to access a binary that your hooks are very likely to call.
