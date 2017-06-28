From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] skopeo: 0.1.18 -> 0.1.22
Date: Wed, 28 Jun 2017 17:29:32 +0000
Message-ID: <26935.c311731023@nixpkgs.nixlore.dev>
In-Reply-To: <26935@nixpkgs.nixlore.dev>
References: <26935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26935#issuecomment-311731023
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus you are right.
There has to be a /etc/docker/certs.d directory that has to be readable by group docker.

because of the dependency https://github.com/projectatomic/skopeo/blob/master/vendor/github.com/containers/image/docker/docker_client.go that relies on this directory since https://github.com/containers/image/commit/3aeae04bfdb976b91cb9c6850aaef7194e1a1950
