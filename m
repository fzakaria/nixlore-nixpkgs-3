From: "alkeryn" <alkeryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: flutter
Date: Thu, 18 Jul 2019 22:44:50 +0000
Message-ID: <36759.c513018560@nixpkgs.nixlore.dev>
In-Reply-To: <36759@nixpkgs.nixlore.dev>
References: <36759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36759#issuecomment-513018560
X-GitHub-Login: alkeryn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't make a working flutter derivation due to its need to write in its install directory
but i managed to get it running thanks to this (also allow to run any binary normally)
https://brianmckenna.org/blog/running_binaries_on_nixos
thought you guys might enjoy it ^
![image](https://user-images.githubusercontent.com/11599075/61497007-654df900-a9be-11e9-9fac-a5885fab2df7.png)

Well the fhs can't access the network so flutter pub get failed, the best workaround i found was to create a symlink to ld in /lib64 and now it works fine without fhs
