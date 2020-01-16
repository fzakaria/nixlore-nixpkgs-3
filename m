From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.tensorflow: 1.15.0 -> 2.0.0
Date: Thu, 16 Jan 2020 07:11:57 +0000
Message-ID: <70910.c575015995@nixpkgs.nixlore.dev>
In-Reply-To: <70910@nixpkgs.nixlore.dev>
References: <70910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70910#issuecomment-575015995
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so the issue is a situation like this:

- Create an environment with optuna -> tensorflow_1, and graph_nets -> tensorflow_2.

When the environment is created, the PYTHONPATH will have to construct a single way to traverse all of the dependencies, so there will ever only be one version of a package referenced. So only tensorflow_1 or (xor) tensorflow_2 can be used, but not both.
