From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl: init at v1.8.1
Date: Mon, 16 Oct 2017 12:29:46 +0000
Message-ID: <30450.c336871871@nixpkgs.nixlore.dev>
In-Reply-To: <30450@nixpkgs.nixlore.dev>
References: <30450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30450#issuecomment-336871871
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jamesthompson we don't have any explicit rule against binary packages but generally prefer builds from source wherever possible.

On the necessity of this vs. the full k8s package, I'm wondering if we could just split the outputs from the main k8s package so folks like you wouldn't need to get the full thing, but we wouldn't be incurring additional maintenance by having two packages with essentially the same tool (but with separate version numbers needing to be bumped regularly, probably getting out of sync, etc.).

@offlinehacker @NeQuissimus any opinion on splitting `kubectl` into a separate output on the main k8s derivation?
