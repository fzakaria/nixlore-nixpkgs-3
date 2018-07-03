From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flask doesn't work with nix-shell
Date: Tue, 03 Jul 2018 22:37:24 +0000
Message-ID: <42924.c402311690@nixpkgs.nixlore.dev>
In-Reply-To: <42924@nixpkgs.nixlore.dev>
References: <42924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42924#issuecomment-402311690
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After looking closer, it seems like Flask is trying to run its executable as a Python script (`Restarting with stat`). Therefore we get a `SyntaxError`.
This is caused by Werkzeug doing some shady stuff for determining what to execute when reloading: https://github.com/pallets/werkzeug/blob/9cdcb93e3aa31f101bdf9477e54c48c40023b110/werkzeug/_reloader.py#L59-L73
I think this should be fixed upstream. Maybe you can create a stripped-down test case for them: When not on Nixpkgs, just create a flask wrapper manually, add that to your PATH and try to run an app that causes reloading.

Anyway, in this specific case, it will work if you add
```
postPatch = ''
  substituteInPlace werkzeug/_reloader.py \
    --replace "rv = [sys.executable]" "return sys.argv"
'';
doCheck = false;
```
to the expression for Werkzeug.
