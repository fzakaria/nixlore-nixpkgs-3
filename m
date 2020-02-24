From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] breezy: init at 3.0.2
Date: Mon, 24 Feb 2020 00:16:11 +0000
Message-ID: <80808.c590134194@nixpkgs.nixlore.dev>
In-Reply-To: <80808@nixpkgs.nixlore.dev>
References: <80808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80808#issuecomment-590134194
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after more investigating, it's because https://github.com/NixOS/nixpkgs/pull/80595 hasn't found it's way into master yet

The pythonImportsCheck phase will run before setuptoolsCheckPhase, which means that the PWD will be set to $out, thus setup.py will not be present
