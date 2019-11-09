From: "alkeryn" <alkeryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: flutter
Date: Sat, 09 Nov 2019 02:09:26 +0000
Message-ID: <36759.c552055457@nixpkgs.nixlore.dev>
In-Reply-To: <36759@nixpkgs.nixlore.dev>
References: <36759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36759#issuecomment-552055457
X-GitHub-Login: alkeryn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trisimix it isn't the way you are supposed to do stuff in nix but here you go:
```
sudo mkdir /lib64;sudo ln -sf $(file -L /usr/bin/env | cut -d"," -f5 | cut -d" " -f3) /lib64/ld-linux-x86-64.so.2
```
then follow the install instruction there
https://flutter.dev/docs/get-started/install/linux
also you can download the android sdk from android studio and you might have to set
the ANDROID_HOME env variable to the path you downloaded the android sdk to

Also for flutter install to work you will need adb to be installed
