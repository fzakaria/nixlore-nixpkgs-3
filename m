From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mailman: postorius & hyperkitty support
Date: Wed, 11 Sep 2019 09:54:14 +0000
Message-ID: <67951.c530309702@nixpkgs.nixlore.dev>
In-Reply-To: <67951@nixpkgs.nixlore.dev>
References: <67951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67951#issuecomment-530309702
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti initially it did not make sense to me to have `mailman-web` in there because it appeared to be configuration only for a module. You then made the point that it actually can be reusable, and I agree now with that. We actually do this in other places as well (I recall jupyter notebook or lab), where the logic is not included in the module so it can be used elsewhere.

Right now, the issue is that the modules are not in a `site-package` folder. That means that, by default, they are not importable. To make them importable they should be in a `site-packages` folder, or an environment variable like `PYTHONPATH` needs to be used to make them importable. In the module, you made it work because `PYTHONPATH` is set using the `--pythonpath` attribute.

The Python packages is meant only for packages that provide importable packages and modules. That means the modules need to be in a `site-packages` folder and the derivation marked in a certain way, using `toPyhonModule` (which `buildPythonPackage`) already does. Functions like `python.buildEnv` and `python.withPackages` rely on this. This is the part that matters to me and why I have this discussion.

Now, Django configuration is typically not put in a default `site-packages` folder because on systems the dependencies are often put separate from the web application configuration, however, there is no harm in doing so.
