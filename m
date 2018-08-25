From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildPythonPackage vs buildPythonApplication
Date: Sat, 25 Aug 2018 05:28:36 +0000
Message-ID: <45503.c415939293@nixpkgs.nixlore.dev>
In-Reply-To: <45503@nixpkgs.nixlore.dev>
References: <45503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45503#issuecomment-415939293
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> REQUEST: could we add a assert or WARNING somewhere in the python abstraction to inform users of that fact? OR could we also inherit the propagatedBuildInputs from the buildPythonApplication?

It's a pity time is wasted on this, but the answer is no, and no. 

This difference with it's behavior in `python.buildEnv` is actually the only functional difference between the two functions, and it exists for a clear reason: a Python env should not get the `site-packages` from an application that just *happens* to be written in Python. In case of an application the fact it is written in Python is an implementation detail. 

This is important so we can have e.g. a Python 3 environment that calls a Python 2 application. Note some additional issues may exist with `PYTHONPATH`, but that needs to be solved elsewhere.

What is needed is a line in the manual explaining this behavior.
