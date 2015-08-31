From: "dfoxfranke" <dfoxfranke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] policycoreutils: fix i686-linux compilation error
Date: Mon, 31 Aug 2015 03:16:23 +0000
Message-ID: <9544.c136241365@nixpkgs.nixlore.dev>
In-Reply-To: <9544@nixpkgs.nixlore.dev>
References: <9544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9544#issuecomment-136241365
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just changed the patch to what I think is a slightly better one. Instead of casting the argument to `unsigned long`, leave it a `size_t`, and change the format argument from `%lu` to `%zu`.
