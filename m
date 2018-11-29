From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slither: init at 0.3.0
Date: Thu, 29 Nov 2018 15:59:59 +0000
Message-ID: <50957.c442887464@nixpkgs.nixlore.dev>
In-Reply-To: <50957@nixpkgs.nixlore.dev>
References: <50957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50957#issuecomment-442887464
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing `python_requires='>=3.6',` in the [`setup.py`](https://github.com/trailofbits/slither/blob/634f48e0a8293fbf82fb8944f3fb5893b3853b70/setup.py#L10) so we need to disable this for interpreter versions older than `3.6`. (pythonAtLeast is useful here)

Also looks like it might want `solc` in PATH https://github.com/trailofbits/slither/blob/99767a1bb46e59c86f6b69933b56a251e6a89004/README.md#configuration
