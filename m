From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: su does not retain `XDG_RUNTIME_DIR`
Date: Fri, 19 Jan 2018 16:36:13 +0000
Message-ID: <34042.c359019816@nixpkgs.nixlore.dev>
In-Reply-To: <34042@nixpkgs.nixlore.dev>
References: <34042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34042#issuecomment-359019816
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should the below generate the `wrong ownership` line or not?

```
$ sudo --preserve-env su --preserve-environment -
# echo $XDG_RUNTIME_DIR
/run/user/1000
# systemsettings5 
QStandardPaths: wrong ownership on runtime directory /run/user/1000, 1000 instead of 0
"Session bus not found\nTo circumvent this problem try the following command (with Linux and bash)\nexport $(dbus-launch)"
```
I think one of the command sequences above (i.e. running systemsettings5) as root in the desktop environment shell of another user should work. Specifically, the command sequence I specified in the first message in this conversation. Thoughts?
