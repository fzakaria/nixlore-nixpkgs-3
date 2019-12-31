From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebsockets: propagate openssl and libuv
Date: Tue, 31 Dec 2019 00:00:19 +0000
Message-ID: <76717.c569831064@nixpkgs.nixlore.dev>
In-Reply-To: <76717@nixpkgs.nixlore.dev>
References: <76717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76717#issuecomment-569831064
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

However, this doesn't mean that the package has an incorrect .pc, which it likely does.

Personally, I'm against propagating libraries because it adds the dev closure (and transitively the dev closure of all dependencies) to package's runtime closure, see https://github.com/NixOS/nixpkgs/pull/71553 for an example bloat
