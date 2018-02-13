From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] conda: init at miniconda3 4.3.31
Date: Tue, 13 Feb 2018 04:18:05 +0000
Message-ID: <34872.c365146232@nixpkgs.nixlore.dev>
In-Reply-To: <34872@nixpkgs.nixlore.dev>
References: <34872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34872#issuecomment-365146232
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jluttine regarding your second question, conda has full support for managing its own environments in `~/.conda/` and switching seamlessly between them; since it saves those envs in its state directory they won't be lost between nix sessions.  I don't think we want to interfere too much with the actual package management and environment management of conda itself, since it's already reasonably good at it, but I could imagine a configurable shellHook that runs `source activate <conda env name>` for you automatically after running `conda-shell`.  Conda is changing the way environments are activated and toggled in the upcoming major version, though, so we might want to hold off on implementing that wrapper feature for the time being.
