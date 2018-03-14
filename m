From: "Avaq" <Avaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installed nodePackage has a dependency issue
Date: Wed, 14 Mar 2018 13:11:33 +0000
Message-ID: <36981.c373015405@nixpkgs.nixlore.dev>
In-Reply-To: <36981@nixpkgs.nixlore.dev>
References: <36981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36981#issuecomment-373015405
X-GitHub-Login: Avaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The script appears to be pinning dependency versions based on the neighbouring dependencies which are already present in the directory. My guess now would be that the `process-nextick-args` package may have already been installed as a dependency of *another* package that needed version 2.0.0. In this case, npm would nest the incompatible version one level deeper to avoid conflicts, but perhaps this pinning script beats npm to it and makes the wrong thing happen?
