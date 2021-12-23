From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] sage: make sage usable as a python library
Date: Thu, 23 Dec 2021 21:41:19 +0000
Message-ID: <58230.c1000534965@nixpkgs.nixlore.dev>
In-Reply-To: <58230@nixpkgs.nixlore.dev>
References: <58230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58230#issuecomment-1000534965
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR's approach probably still works, but upstream is currently undergoing a big modularization effort (https://trac.sagemath.org/ticket/29705) that would probably make it easier to support importing parts of Sage from Python. A part of this process which already exists the `sage_conf` module, through which downstream distributions can provide dependency location data to Sage in a robust way (https://trac.sagemath.org/ticket/29038), replacing our wrapper. See https://github.com/sagemath/sage/tree/develop/pkgs/sage-conf, `sage_conf.py.in` in particular, for an example. Personally I am waiting until most of the modularization effort happens before adapting Nixpkgs, since I don't have a lot of time now, but help with implementing `sage_conf` is very welcome!
