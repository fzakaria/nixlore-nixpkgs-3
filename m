From: "sorpaas" <sorpaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: etcdctl fails to add user
Date: Wed, 06 Jul 2022 04:34:11 +0000
Message-ID: <17872.c1175770247@nixpkgs.nixlore.dev>
In-Reply-To: <17872@nixpkgs.nixlore.dev>
References: <17872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17872#issuecomment-1175770247
X-GitHub-Login: sorpaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is the actual culprit https://github.com/bgentry/speakeasy/blob/master/speakeasy_unix.go#L19
`speakeasy`, which `etcdctl` depends on, hard codes its `stty` path at `/bin/stty`.
