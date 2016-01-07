From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replace /usr/bin/python in ansible modules
Date: Thu, 07 Jan 2016 22:15:17 +0000
Message-ID: <12217.c169823553@nixpkgs.nixlore.dev>
In-Reply-To: <12217@nixpkgs.nixlore.dev>
References: <12217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12217#issuecomment-169823553
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adnelson I actually have an open ticket about this with Ansible, but I don't think this is the correct way to fix it unfortunately. Ansible actively looks at shebangs in all the scripts it runs and will often rewrite the shebang to match the python interpreter it thinks is the correct one for the host in question. Using `env` breaks that mechanism. Their module guide actively tells us not to do that, for better or worse.

I believe the correct way to handle this, as far as the Ansible folks are concerned, is to use `ansible_python_interpreter`. See https://github.com/ansible/ansible/issues/13421 for an issue with it, though.
