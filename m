From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to adjust laptop monitor brightness with plasma 5.16
Date: Mon, 07 Oct 2019 13:48:14 +0000
Message-ID: <69150.c539019951@nixpkgs.nixlore.dev>
In-Reply-To: <69150@nixpkgs.nixlore.dev>
References: <69150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69150#issuecomment-539019951
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like, _mudrii_ just above:
```
          ACTION=="add", SUBSYSTEM=="backlight", RUN+="${pkgs.coreutils}/bin/chgrp video %S%p/brightness", RUN+="${pkgs.coreutils}  /bin/chmod g+w %S%p/brightness"
```
I mean, that he has `chgrp video`.
