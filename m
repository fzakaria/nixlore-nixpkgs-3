From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for 17.09
Date: Fri, 15 Sep 2017 06:22:47 +0000
Message-ID: <28643.c329692976@nixpkgs.nixlore.dev>
In-Reply-To: <28643@nixpkgs.nixlore.dev>
References: <28643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28643#issuecomment-329692976
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About [jscoverage](https://hydra.nixos.org/build/60904349/nixlog/1). Newer gcc is picking up an error about casting int to pointer. However the value in question is always 0, so it's not really an error. Do we (a) patch the source, (b) adjust the CFLAGS, or (c) delete the package (it has been [deprecated](http://siliconforks.com/jscoverage/) in favour of a java implementation). cc @chaoflow
