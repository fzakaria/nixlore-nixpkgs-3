From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: add authentication option
Date: Sun, 20 Oct 2019 09:19:11 +0000
Message-ID: <68353.c544235097@nixpkgs.nixlore.dev>
In-Reply-To: <68353@nixpkgs.nixlore.dev>
References: <68353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68353#issuecomment-544235097
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc @aanderse I agree that it's definitely not ideal, but find it a necessary evil. The alternatives I can think of seem worse to me:
- all modules are responsible for provisioning their own database
- manual intervention needed
- dropping the modules requiring a database

Am I missing a better alternative?

Also, note that this is not actually about `ensureDatabases` or `ensureUsers`, since they already exist - it's about extending their functionality. The current alternative is to implement the necessary features locally in the module that needs it, like we did for [GitLab](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/gitlab.nix#L607-L624).
