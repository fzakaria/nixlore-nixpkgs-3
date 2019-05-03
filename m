From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: Sandbox the service using systemd
Date: Fri, 03 May 2019 01:32:08 +0000
Message-ID: <60646.c488887525@nixpkgs.nixlore.dev>
In-Reply-To: <60646@nixpkgs.nixlore.dev>
References: <60646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60646#issuecomment-488887525
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a quick example here are some of the things I would like to see tested for `apacheHttpd` to run as non root:

- a wide variety of modules, both those included in nixpkgs and those not
  * according to [wikipedia](https://en.wikipedia.org/wiki/List_of_Apache_modules) there are at least 157 modules
   * ideally you would get a good spread of these, including some proprietary modules
- all supported `mpm` types tested thoroughly
- performance and load testing in heavy environments along with metrics

While some of this might seem like overkill I think it is important to keep in mind that apache was designed to run as root and weird bugs can pop up in places you might never expect when you run software in ways which were not intended. We don't want to push a change like this into production and break a bunch of production machines when people upgrade to 19.09.

Please consider what the `nginx` equivalents of my points would be, if applicable.
