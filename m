From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remmina: clean up
Date: Sat, 27 Oct 2018 17:15:09 +0000
Message-ID: <49254.c433638554@nixpkgs.nixlore.dev>
In-Reply-To: <49254@nixpkgs.nixlore.dev>
References: <49254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49254#issuecomment-433638554
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could add `secretServiceSupport` argument but `libsecret` is relatively light (42 MB closure, but all its dependencies are already included in remina’s closure). Moreover, unlike `libgnome-keyring`, it is a cross-DE standard. Is making the closure 1 MB smaller really worth making the expression more complicated?
