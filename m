From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wfuzz: init at 2.4.2
Date: Thu, 19 Dec 2019 20:45:07 +0000
Message-ID: <76058.r334920285@nixpkgs.nixlore.dev>
In-Reply-To: <76058@nixpkgs.nixlore.dev>
References: <76058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76058#pullrequestreview-334920285
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If want this available as a python package and as an application. I would put the expression in python-modules, and then use `with python3Packages; toPythonApplication wfuzz;`

the problem right now is that you are introducing the python37 interpreter to all version of the python modules currently
