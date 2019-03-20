From: "zetok" <zetok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice-6.1.5.2 is broken (fails to open any files)
Date: Wed, 20 Mar 2019 16:45:07 +0000
Message-ID: <57957.c474923815@nixpkgs.nixlore.dev>
In-Reply-To: <57957@nixpkgs.nixlore.dev>
References: <57957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57957#issuecomment-474923815
X-GitHub-Login: zetok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Do I understand correctly that a freshly created user with a en_US.UTF-8 locale gets the same problem?

~Yep, on a fresh user with `LANG=en_GB.UTF-8` and `LC_MESSAGES=en_US.UTF-8`  trying to open a file with unicode in filename results in an error.

Other locale variables are not set.

With `LANG=C` LO 6.2.1.2 opens the file, but there's another problem with tooltip:
![20190320 16:42:23 ](https://user-images.githubusercontent.com/3148759/54702627-23579800-4b2f-11e9-84fa-99ff7b852c55.png)
