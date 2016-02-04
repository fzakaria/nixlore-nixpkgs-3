From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add nix packages for plugins for Jenkins + allow using them in the service config.
Date: Thu, 04 Feb 2016 12:00:28 +0000
Message-ID: <12743.c179790266@nixpkgs.nixlore.dev>
In-Reply-To: <12743@nixpkgs.nixlore.dev>
References: <12743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12743#issuecomment-179790266
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I hadn't seen that directory, thanks for pointing it out.

Running
```
curl -v https://updates.jenkins-ci.org/1.642/latest/github-api.hpi > /dev/null
```
I get a redirect to:

< Location: https://updates.jenkins-ci.org/download/plugins/github-api/1.72/github-api.hpi

And for an older version of jenkins:
```
curl -v https://updates.jenkins-ci.org/1.554/latest/github-api.hpi > /dev/null
```
It redirects to the same (most recent) github-api:

< Location: https://updates.jenkins-ci.org/download/plugins/github-api/1.72/github-api.hpi

So I don't think we can use this although it would have been nice :/

The correct long term solution IMO is to build each plugin from source (but that requires better java build support, cf e.g. https://github.com/NixOS/nixpkgs/pull/12770)
