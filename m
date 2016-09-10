From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] docker: 1.10.3 -> 1.12.1
Date: Sat, 10 Sep 2016 23:22:53 +0000
Message-ID: <18481.c246151659@nixpkgs.nixlore.dev>
In-Reply-To: <18481@nixpkgs.nixlore.dev>
References: <18481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18481#issuecomment-246151659
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 from me, I have tested this with docker-compose 1.8.0, that was merged few days back, besides the issue that you can not use usernames anymore `docker run -it --rm --user "matejc" -v /etc/passwd:/etc/passwd:ro ...` but you have to use `docker run -it --rm --user 1001 ...` because bound mounts happen after resolving usernames, but that is a docker/runc issue (according to their issue tracker is not going to be fixed)
