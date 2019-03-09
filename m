From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: appimage-run can't run digikam
Date: Sat, 09 Mar 2019 20:56:35 +0000
Message-ID: <57127.c471221190@nixpkgs.nixlore.dev>
In-Reply-To: <57127@nixpkgs.nixlore.dev>
References: <57127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57127#issuecomment-471221190
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is a useful list. I used a bash monster to look for libraries missing in our `appimage-run`:

```bash
$ sed -e 's/#.*//' -e '/^\s*$/d' excludelist | while read line; do nix-locate $line | grep 'appimage-run'>/dev/null || echo "$line"; done
libthai.so.0
libharfbuzz.so.0
libcom_err.so.2
libgpg-error.so.0
libkeyutils.so.1
libp11-kit.so.0
libgpg-error.so.0
libjack.so.0
libfribidi.so.0
```
