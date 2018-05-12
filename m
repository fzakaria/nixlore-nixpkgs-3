From: "PsyanticY" <PsyanticY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.mail-parser: init at 3.3.1
Date: Sat, 12 May 2018 21:01:12 +0000
Message-ID: <40353.c388582575@nixpkgs.nixlore.dev>
In-Reply-To: <40353@nixpkgs.nixlore.dev>
References: <40353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40353#issuecomment-388582575
X-GitHub-Login: PsyanticY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda  Fixed the decoding issue. When building the package on python 3.6 it complaion about the unavailability of the package "ipaddress". it turns out that the package is enabled for python 3.2 or less.
`ipaddress = if (pythonAtLeast "3.3") then null else buildPythonPackage rec{`
I removed that and build if for python36 and 35 successfully. I think  the `(pythonAtLeast "3.3")` was due to this description of the package "Python 3.3+'s ipaddress for Python 2.6, 2.7, 3.2." i created an issue and asked the package owner why is that the case. he affirmed the following: ""By the way, 3.3+ means 3.3 or any newer version, e.g. 3.4, 3.5, 3.6, 4.0.""", here is the  [issue](https://github.com/phihag/ipaddress/issues/41)
