From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request for fail-safe rollback feature
Date: Tue, 30 Jul 2019 09:57:09 +0000
Message-ID: <65477.c516352030@nixpkgs.nixlore.dev>
In-Reply-To: <65477@nixpkgs.nixlore.dev>
References: <65477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65477#issuecomment-516352030
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The user could declare a healthcheck process that gets executed on boot. It could just be `sleep 300 && curl -sfL http://localhost:8080` for example. If the healthcheck fails the system would rollback.

That type of approach is used in Kubernetes to determine if a container is healthy or needs to be replaced.
