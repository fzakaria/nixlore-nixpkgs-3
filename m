From: "shdpl" <shdpl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ddclient: WARNING: file /run/ddclient/ddclient.conf: file /run/ddclient/ddclient.conf must be accessible only by its owner.
Date: Mon, 19 Apr 2021 00:30:54 +0000
Message-ID: <48433.c822096621@nixpkgs.nixlore.dev>
In-Reply-To: <48433@nixpkgs.nixlore.dev>
References: <48433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48433#issuecomment-822096621
X-GitHub-Login: shdpl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should that not be reopened?
Is including `-o ddclient` and replacing `-m666` with `-m600` in ExecStartPre like this:
```ExecStartPre = "!${lib.getBin pkgs.coreutils}/bin/install -o ddclient -m600 ${cfg.configFile} /run/${RuntimeDirectory}/ddclient.conf";```
a valid solution?
I'm not sure if the user name is guaranteed to be unique
