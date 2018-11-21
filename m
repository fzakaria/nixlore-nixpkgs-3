From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kubelet service doesn't start on a system with swap
Date: Wed, 21 Nov 2018 13:08:48 +0000
Message-ID: <50443.c440656368@nixpkgs.nixlore.dev>
In-Reply-To: <50443@nixpkgs.nixlore.dev>
References: <50443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50443#issuecomment-440656368
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MasseGuillaume You can set `services.kubernetes.kubelet.extraOpts = ["--fail-swap-on=false"];` to disable this kubelet behavior. 

See: https://kubernetes.io/docs/reference/command-line-tools-reference/kubelet/
