From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Python: autogenerate PyPI source data
Date: Mon, 25 Apr 2016 12:07:52 +0000
Message-ID: <14927.c214284432@nixpkgs.nixlore.dev>
In-Reply-To: <14927@nixpkgs.nixlore.dev>
References: <14927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14927#issuecomment-214284432
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A function like `fetchPyPI` that obtains the url and hash via the JSON API as I do now is indeed a much lighter-weight option. The only downside is having to set the version manually. And it would be a bit more verbose.

Or we could have `fetchPyPI` and also still generate a list with meta-data and available versions per package. I can also leave `buildPythonPackage` untouched and create instead say `buildPyPIPackage` that uses `buildPythonPackage`. 

What we need is to find an agreement on what kind of data we want to have in NIxpkgs and what not. 
And as I think @copumpkin wrote somewhere else as well: do we want to have all packages, or a curated list. In case of the latter it would make sense having to explicitly set the version.
