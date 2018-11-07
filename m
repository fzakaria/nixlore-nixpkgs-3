From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ansible py3
Date: Wed, 07 Nov 2018 13:05:21 +0000
Message-ID: <49764.c436616229@nixpkgs.nixlore.dev>
In-Reply-To: <49764@nixpkgs.nixlore.dev>
References: <49764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49764#issuecomment-436616229
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why are `ansible` and `ansible-list` not moved into `python-modules` and exposed as applications in `all-packages` for compatibility? Two packages `pytest-ansible` and `ansible-lint` already depend on `ansible` as a library. I am working on two packages [ansible-kernel](https://github.com/ansible/ansible-jupyter-kernel) and [ansible-runner](https://github.com/ansible/ansible-runner) that both have python 27 and 3.5+ support and depend on `ansible` as a module. Currently I run into an error because of python 2 -> 3 issues.
