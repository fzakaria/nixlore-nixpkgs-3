From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cassandra: reorganize packages and improvements - call for further help
Date: Wed, 16 Mar 2016 19:30:56 +0000
Message-ID: <13940.c197504720@nixpkgs.nixlore.dev>
In-Reply-To: <13940@nixpkgs.nixlore.dev>
References: <13940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13940#issuecomment-197504720
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it possible to tell it where to look for cassandra.yaml on the command line or with java/environment variables?

Yes we can use `CASSANDRA_CONF`:

>  CASSANDRA_CONF -- Directory containing Cassandra configuration files.

I also think that the best way would be to construct the config files from nix configuration.  I will have a look at writing a service for the package.  

Can anybody help with the missing `readline` support for the `cqlsh` python script?  I already tried adding `wrapProgram $out/bin/cqlsh --prefix PATH : ${python}/bin --prefix PYTHONPATH : "$(toPythonPath ${python.modules.readline})"` but that didn't help either...
