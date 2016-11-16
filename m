From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: broken package: Pitivi
Date: Wed, 16 Nov 2016 10:31:14 +0000
Message-ID: <20449.c260910902@nixpkgs.nixlore.dev>
In-Reply-To: <20449@nixpkgs.nixlore.dev>
References: <20449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20449#issuecomment-260910902
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That error occurs because the interpreter cannot find the Python modules. The "old" solution is to create a wrapper that sets `PYTHONPATH`. A better solution is to instead create a Python environment that can find the modules without setting `PYTHONPATH`. 

I've tried that, and found out that, while Pitivi requires Python 3, some modules it depends on were build against Python 2. This is a problem.
