From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python: Could not install packages due to an EnvironmentError
Date: Thu, 11 Oct 2018 02:47:58 +0000
Message-ID: <48146.c428800633@nixpkgs.nixlore.dev>
In-Reply-To: <48146@nixpkgs.nixlore.dev>
References: <48146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48146#issuecomment-428800633
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at it more closely, it seems like the development version cmd2 appears as 0.1 while my setup.py requires cmd2>0.9 so nix/pip tries to uninstall the dev version and replace it with the pypi one. Hopefully, it fails at uninstalling the dev version so it still uses it :s xD

So the question is why the dev version appears as 0.1.dev. I will ask on cmd2 repo.

NB: I tried `deepClone = true;` because of the warning `warnings.warn('"%s" is shallow and may cause errors' % (wd.path,))` to no avail.
