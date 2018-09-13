From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libxnd, libndtypes: refactor add support for darwin
Date: Thu, 13 Sep 2018 19:15:24 +0000
Message-ID: <46578.c421120413@nixpkgs.nixlore.dev>
In-Reply-To: <46578@nixpkgs.nixlore.dev>
References: <46578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46578#issuecomment-421120413
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah it is done for cross on other things to force configure scripts to use the right linker. But then some configure scripts are crazy and have *defaults* like `LD ?= gcc` for this. I've seen a `CCLD` environment variable instead, which is a much better way to use a C compiler for linking but also be independent of`CC`. That is what upstream ought to use.
