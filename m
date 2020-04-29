From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos.users-groups: Set up subuid/subgid mappings for all normal users
Date: Wed, 29 Apr 2020 06:43:26 +0000
Message-ID: <86278.c621019242@nixpkgs.nixlore.dev>
In-Reply-To: <86278@nixpkgs.nixlore.dev>
References: <86278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86278#issuecomment-621019242
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Podman 1.9.0 features experimental support  for `podman run --userns=auto`, which automatically allocates a unique UID and GID range for the new container's user namespace. I think this also supported by the containers.conf format: https://github.com/containers/common/blob/e4f05461c7833dec2d42a2521f8f3e0fb9735e05/pkg/config/config.go#L169-L173
