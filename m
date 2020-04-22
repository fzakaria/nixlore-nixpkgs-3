From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python virtualenv not working because of sys.prefix mismatch
Date: Wed, 22 Apr 2020 17:00:48 +0000
Message-ID: <66366.c617905290@nixpkgs.nixlore.dev>
In-Reply-To: <66366@nixpkgs.nixlore.dev>
References: <66366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66366#issuecomment-617905290
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When possible, I recommend *not* using `virtualenv` but `venv`, which is part of the standard library in Python 3. No need to create a `python.withPackages` then. This won't work well if you want to use Nixpkgs Python packages as input, but that's anyway not recommended.

Edit: note there are actually good reasons to use `virtualenv`.
