From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyproj1: Added support for version 1.9.6
Date: Fri, 24 Jan 2020 03:48:41 +0000
Message-ID: <78092.c577980332@nixpkgs.nixlore.dev>
In-Reply-To: <78092@nixpkgs.nixlore.dev>
References: <78092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78092#issuecomment-577980332
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the python-modules package set, this creates an issue. Because if you're in an environment where packageA needs pyproj1 ,and packageB needs pyproj2, then PYTHONPATH will have both packages on it. However, when it goes to do `import pyproj`, it will only resolve to one of the packages. This will break either packageA or packageB in a subtle way
