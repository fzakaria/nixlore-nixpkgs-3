From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: fix cycle in bin output
Date: Fri, 16 Sep 2016 21:31:43 +0000
Message-ID: <18605.c247714040@nixpkgs.nixlore.dev>
In-Reply-To: <18605@nixpkgs.nixlore.dev>
References: <18605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18605#issuecomment-247714040
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't seem to be a go-only thing, at least mariadb has needed similar things in the past: 5ced92f83bb260c59d58daec8e871d8a349b4467. I would guess that the underlying reason is that Darwin doesn't do the equivalent of Linux's `patchelf --shrink-rpath`, but I could be totally wrong.
