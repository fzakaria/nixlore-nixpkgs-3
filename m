From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.sip: rename the module from PyQt5.sip back to sip
Date: Wed, 26 Dec 2018 04:26:47 +0000
Message-ID: <52897.c449901291@nixpkgs.nixlore.dev>
In-Reply-To: <52897@nixpkgs.nixlore.dev>
References: <52897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52897#issuecomment-449901291
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since `-n PyQt5.sip` does not work with PyQt5 < 5.11, the projects will not adopt it unconditionally, and so far two projects have even rejected to support it:

- https://github.com/Ultimaker/libArcus/issues/76
- https://issues.qgis.org/issues/19476

and one has not responded to the bug report:

- https://github.com/veusz/veusz/issues/286

It seems that sticking to `sip` is currently the best.
