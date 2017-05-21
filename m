From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Handle submodules for type "either"
Date: Sun, 21 May 2017 22:30:25 +0000
Message-ID: <14053.c302967810@nixpkgs.nixlore.dev>
In-Reply-To: <14053@nixpkgs.nixlore.dev>
References: <14053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14053#issuecomment-302967810
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing a problem where I'm doing something like

`types.either (types.submodule submodule1) (types.submodule submodule2);`

where the 2 submodules have different options inside (for example the first one has option `a` and the second one option `b` inside), and I get the error:

`error: The option `myoption.b` defined in ... does not exist.`

It seems to bail out immediately checking only the left side of the `either`, instead of allowing that either side's types are allowed.

Is it possible that this issue was not fully solved?
