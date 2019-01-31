From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: remove x86_64-darwin from platforms
Date: Thu, 31 Jan 2019 18:13:43 +0000
Message-ID: <55005.c459447992@nixpkgs.nixlore.dev>
In-Reply-To: <55005@nixpkgs.nixlore.dev>
References: <55005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55005#issuecomment-459447992
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is removing Darwin as a platform really what we want to do here? Does Racket upstream support Darwin? If so, I think `broken = stdenv.isDarwin` would be more appropriate, since the lack of Darwin support is a Nixpkgs bug, rather than something fundamental to the package.
