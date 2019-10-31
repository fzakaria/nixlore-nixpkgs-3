From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] itstool: 2.0.2 -> 2.0.6
Date: Thu, 31 Oct 2019 10:28:48 +0000
Message-ID: <72342.c548305295@nixpkgs.nixlore.dev>
In-Reply-To: <72342@nixpkgs.nixlore.dev>
References: <72342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72342#issuecomment-548305295
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, the zenity build failure is because it uses `gnome-doc-utils` which is a Python 2 application, which depends on `libxml2Python` and propagates it. This ends up in `zenity` as a build time dependency, causing a mixture of Python 2 and 3 libraries.

Python libraries and especially applications ideally should not propagate their dependencies, but we're not there yet. We should be able to work around this by adding `libxml2Python` to `pythonPath` instead of `propagatedBuildInputs`.
