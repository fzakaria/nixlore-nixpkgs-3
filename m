From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-containers: add missing kubelet dependency for container systemd services
Date: Thu, 23 Jan 2020 08:25:05 +0000
Message-ID: <78313.r347121608@nixpkgs.nixlore.dev>
In-Reply-To: <78313@nixpkgs.nixlore.dev>
References: <78313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78313#pullrequestreview-347121608
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

If I understand well, you would like to load Docker image in order to use them with the `docker-containers` module. There is currently nothing to do this and it seems to me all images used by `docker-containers` have to be fetched from an Docker registry.

In this context, I'm not in favor of adding a dependency to the kubelet service, just to load Docker images.

Instead, I think you could add a `seedDockerImage` option in the `docker-container` module and add some code to load this Docker image in the `ExecStartPre` script of the container systemd service (something similar to the kubelet module).

If you need to load Docker images for testing purpose, you could use the `dockerPreloader` module to speed up your tests since it avoids the Docker load at runtime.
