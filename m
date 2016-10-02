From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openshot-qt: 2.0.7 -> 2.1.0
Date: Sun, 02 Oct 2016 21:27:42 +0000
Message-ID: <19172.c250997281@nixpkgs.nixlore.dev>
In-Reply-To: <19172@nixpkgs.nixlore.dev>
References: <19172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19172#issuecomment-250997281
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tohl

I manage to build it with `buildPythonApplication` after patching the source to not write any configuration files in $HOME. However, it can't seem to run without any configuration files. That's just...really bad.

If you want to use this package, I recommend you inform upstream not to write to the users $HOME folder from the `setup.py` file, and also that, when running `openshot-qt` they should _check_ whether configuration files are present and if not create them, instead of just aborting.
