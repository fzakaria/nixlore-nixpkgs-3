From: "ip1981" <ip1981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Don't conflate dependencies in `setup.sh`
Date: Sun, 30 Jul 2017 15:11:38 +0000
Message-ID: <4855.c318908187@nixpkgs.nixlore.dev>
In-Reply-To: <4855@nixpkgs.nixlore.dev>
References: <4855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4855#issuecomment-318908187
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build-host-target triad is quite clear, but `target` is not applicable to the most of software, it's only relevant to compilers:

* **build** is where we build/compile software.
* **host** is where this software will run.
* **target** is where software built by this software will run :)

E. g. we can build  GCC on linux (_build_), which will run on Windows (_host_), but compile binaries for solaris (_target_).
