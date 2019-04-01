From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JupyterHub doesn't see JupyterLab
Date: Mon, 01 Apr 2019 09:56:04 +0000
Message-ID: <58662.c478514541@nixpkgs.nixlore.dev>
In-Reply-To: <58662@nixpkgs.nixlore.dev>
References: <58662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58662#issuecomment-478514541
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out that the docs were a bit incorrect. The Hub needs to be launched as:

```
jupyterhub --Spawner.cmd='jupyter-labhub'
```

Then it works.
