From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.5-pip is missing bin/pip
Date: Tue, 16 Feb 2016 15:17:47 +0000
Message-ID: <12190.c184725011@nixpkgs.nixlore.dev>
In-Reply-To: <12190@nixpkgs.nixlore.dev>
References: <12190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12190#issuecomment-184725011
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My suggestion would work only if you use `buildPythonPackage`, and therefore doesn't work with a Python environment without any packages, so let's not do that.

Making `bootstrapped-pip` simply `pip` as @domenkozar is the easiest since `buildPythonPackage` is circumvented then. 

Adding `installFlags` as @abbradar proposes could maybe be useful for other use cases as well, although I have none in mind now. Unless we have other use cases I don't think we should add an option just yet.
