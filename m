From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Docker-containers: Consider the exit status of docker run in ExecStop
Date: Fri, 27 Dec 2019 01:51:06 +0000
Message-ID: <76444.c569164585@nixpkgs.nixlore.dev>
In-Reply-To: <76444@nixpkgs.nixlore.dev>
References: <76444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76444#issuecomment-569164585
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't know about `$SERVICE_RESULT`; this looks like a good thing.

If I recall correctly, the redundant `docker rm` is there to account for unusual situations like what happens if the system crashes hard while a container is running: when it boots up again, the old container still exists (I think) but is stopped, so `docker run` can't create another one with the same name.
