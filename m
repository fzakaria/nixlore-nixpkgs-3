From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv4: init at 4.0.0
Date: Mon, 26 Nov 2018 17:49:11 +0000
Message-ID: <51027.c441732407@nixpkgs.nixlore.dev>
In-Reply-To: <51027@nixpkgs.nixlore.dev>
References: <51027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51027#issuecomment-441732407
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@basvandijk I just tested the Python support with the following expression (I checked out your branch locally):

``` nix
with import ./. { };
{
  env-py3 = python3.withPackages (ps: [ ps.opencv4 ]);
  env-py2 = python.withPackages (ps: [ ps.opencv4 ]);
}
```

The output path has a python directory (with a setup.py and a `cv2` directory with the python bindings), but they are not usable, as there's no built Python artifact that can be used automatically (they usually live in `lib/pythonX.X/site-packages`).

Unfortunately I don't know the package well enough to provide a reliable approach for fixing this.

Apart from that the expressions seems fine, if Borg is happy, this should be mergeable soon. Thanks a lot for the work! :+1:
