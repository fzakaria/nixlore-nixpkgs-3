From: "NicolasGuilloux" <NicolasGuilloux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulauncher: 4.4.0.r1 -> 5.6.1
Date: Sun, 08 Mar 2020 00:34:59 +0000
Message-ID: <81207.c596152433@nixpkgs.nixlore.dev>
In-Reply-To: <81207@nixpkgs.nixlore.dev>
References: <81207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81207#issuecomment-596152433
X-GitHub-Login: NicolasGuilloux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hum I tested the application, and it seems really good :)

I get a new error though. It seems that the python `websocket` library is mandatory for each extension. Indeed, I get the same error during the extension import process.
```
file:///nix/store/461vbpcm4vaymwn649nsgj6d0x34xg09-ulauncher-5.6.1/share/ulauncher/preferences/dist/static/js/app.3ac7a6c3198ad21851fb.js:4919:18: CONSOLE ERROR TypeError: e.cancel is not a function. (In 'e.cancel()', 'e.cancel' is undefined)
Traceback (most recent call last):
  File "/home/nover/.local/share/ulauncher/extensions/com.github.brpaz.ulauncher-jetbrains/main.py", line 7, in <module>
    from ulauncher.api.client.Extension import Extension
  File "/nix/store/461vbpcm4vaymwn649nsgj6d0x34xg09-ulauncher-5.6.1/lib/python3.7/site-packages/ulauncher/api/client/Extension.py", line 8, in <module>
    from ulauncher.api.client.Client import Client
  File "/nix/store/461vbpcm4vaymwn649nsgj6d0x34xg09-ulauncher-5.6.1/lib/python3.7/site-packages/ulauncher/api/client/Client.py", line 8, in <module>
    import websocket
ModuleNotFoundError: No module named 'websocket'
2020-03-08 01:32:54,784 | ERROR | ulauncher.api.server.ExtensionRunner: _run_process() | Extension "com.github.brpaz.ulauncher-jetbrains" exited instantly with code 1
```
