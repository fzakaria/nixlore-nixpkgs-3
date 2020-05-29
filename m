From: "pstch" <pstch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/haproxy: add reloading support, use upstream service hardening
Date: Fri, 29 May 2020 15:35:59 +0000
Message-ID: <88434.c636039760@nixpkgs.nixlore.dev>
In-Reply-To: <88434@nixpkgs.nixlore.dev>
References: <88434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88434#issuecomment-636039760
X-GitHub-Login: pstch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg Yes. I had added a check of the configuration in `ExecReload`, but it seems I accidentally dropped it. I updated the PR to add it again, now if the configuration file is invalid the old instance will keep running, but reloading will return a non-zero exit code.
