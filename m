From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl: init at v1.8.1
Date: Mon, 16 Oct 2017 11:49:51 +0000
Message-ID: <30450.c336863354@nixpkgs.nixlore.dev>
In-Reply-To: <30450@nixpkgs.nixlore.dev>
References: <30450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30450#issuecomment-336863354
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to understand why you're packaging the prebuilt binary vs. building the code yourself. Can you elaborate on that?

> As far as I can tell there is no hosted tarball archive for this binary, hence this binary install approach.

Do you mean that they don't host the source anywhere? https://github.com/kubernetes/kubernetes/tree/master/pkg/kubectl would probably work fine with a `fetchFromGitHub` subdirectory or the like. We also have a full k8s package from @offlinehacker and others that might also include kubectl.
