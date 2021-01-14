From: "sagehane" <sagehane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: USB controller not detected
Date: Thu, 14 Jan 2021 23:34:01 +0000
Message-ID: <75774.c760544899@nixpkgs.nixlore.dev>
In-Reply-To: <75774@nixpkgs.nixlore.dev>
References: <75774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75774#issuecomment-760544899
X-GitHub-Login: sagehane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Didn't #105749 fix this issue?

You should just have to set:
```
services.udev.packages = [ pkgs.dolphinEmu ];
```

It certainly worked for my `dolphinEmuMaster` with
```
services.udev.packages = with pkgs; [ dolphinEmuMaster ];
```
