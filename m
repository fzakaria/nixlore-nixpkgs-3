From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hpl: init at 2.3
Date: Fri, 12 Apr 2019 22:13:17 +0000
Message-ID: <59281.c482739247@nixpkgs.nixlore.dev>
In-Reply-To: <59281@nixpkgs.nixlore.dev>
References: <59281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59281#issuecomment-482739247
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 Thanks!
As for the issue that that one needs openmpi and hpl as two packages: this is a more general problem with all applications that use MPI. The launcher (mpirun or mpiexec) is essentially required to run the application properly. I have tried to solve this for some apps (locally) by sym-linking mpirun to the target app output but this not really elegant either. I am still looking for the best nix-way to solve this issue.
