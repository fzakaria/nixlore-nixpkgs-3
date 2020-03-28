From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: General infrastructure for packaging Python packages that use PyO3 / maturin to build native Rust extensions
Date: Sat, 28 Mar 2020 20:31:38 +0000
Message-ID: <83614.c605515706@nixpkgs.nixlore.dev>
In-Reply-To: <83614@nixpkgs.nixlore.dev>
References: <83614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83614#issuecomment-605515706
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the Python world it is common that a back-end or build tool (often `setuptools` but also `meson`) produces a wheel, and a front-end (typically `pip`) installs it. `buildPythonPackage` does this using hooks.

I'm unfamiliar with the packages in question. I suppose it's some extension modules, and then some Python code. Ideally a build tool is used that can build a wheel. If not, it indeed becomes hacky.
