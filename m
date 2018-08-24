From: "tkerber" <tkerber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Mark nvidia driver as broken on 4.18
Date: Fri, 24 Aug 2018 10:44:16 +0000
Message-ID: <45509.c415723167@nixpkgs.nixlore.dev>
In-Reply-To: <45509@nixpkgs.nixlore.dev>
References: <45509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45509#issuecomment-415723167
X-GitHub-Login: tkerber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that your commit breaks evaluation for all kernels, as the kernel parameter may be null (i.e. `meta.broken` can't be evaluated).
