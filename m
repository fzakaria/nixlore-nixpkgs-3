From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] masterpdfeditor: init at 4.2.70
Date: Mon, 16 Oct 2017 10:12:29 +0000
Message-ID: <27790.c336842706@nixpkgs.nixlore.dev>
In-Reply-To: <27790@nixpkgs.nixlore.dev>
References: <27790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27790#issuecomment-336842706
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai, @FRidh: I rebased this on latest master and tried executing, both using `nix-shell` and directly from the nix store. In both cases, it complained like this:

```
# nix-shell -p masterpdfeditor -I nixpkgs=$PWD --run "masterpdfeditor4"
This application failed to start because it could not find or load the Qt platform plugin "xcb"
in "".

Reinstalling the application may fix this problem.
/run/user/1000/nix-shell.zggzXe/rc: line 1: 29223 Aborted                 masterpdfeditor4
```

Did anything change by now in how QT applications should be wrapped?
