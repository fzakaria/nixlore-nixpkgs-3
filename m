From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expect: patch configure after the autoreconf phase, not before it
Date: Thu, 13 Feb 2020 16:04:30 +0000
Message-ID: <80006.c585833837@nixpkgs.nixlore.dev>
In-Reply-To: <80006@nixpkgs.nixlore.dev>
References: <80006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80006#issuecomment-585833837
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill you're spot on. The only change needed is to change the `postPatch` into `preConfigure` so that `configure` gets patched after the `autoreconf` phase. I'll force-push an fix.
