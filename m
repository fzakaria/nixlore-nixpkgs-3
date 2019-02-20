From: "apeschar" <apeschar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: Elasticsearch command line utilities broken
Date: Wed, 20 Feb 2019 11:09:19 +0000
Message-ID: <56064.c465530322@nixpkgs.nixlore.dev>
In-Reply-To: <56064@nixpkgs.nixlore.dev>
References: <56064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56064#issuecomment-465530322
X-GitHub-Login: apeschar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it work when you set JAVA_HOME, as is done for elasticsearch-plugin?

If so, you might add this to the installPhase in pkgs/servers/search/elasticsearch/default.nix and see if that fixes the build:

~~~
wrapProgram $out/bin/elasticsearch-cli --set JAVA_HOME "${jre_headless}"
~~~
