From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix python LTI
Date: Tue, 21 Jun 2016 21:50:31 +0000
Message-ID: <16407.c227583414@nixpkgs.nixlore.dev>
In-Reply-To: <16407@nixpkgs.nixlore.dev>
References: <16407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16407#issuecomment-227583414
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, looking closely, the issue is related to the fact that the build works locally because the build process downloads mock 1.0.1.
I could reproduce the build failure at hydra[1] by deactivating network connections.
So this package needs mock 1.0.1, and this was not noticed because builds outside of hydra fetch it themselves.

How is it that local build are not exactly the same as hydra builds ?

[1] https://hydra.nixos.org/build/36957065
