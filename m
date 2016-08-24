From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When a local kernel build is needed, there needs to be a way to only build modules that are actually used.
Date: Wed, 24 Aug 2016 05:15:47 +0000
Message-ID: <17949.c241959690@nixpkgs.nixlore.dev>
In-Reply-To: <17949@nixpkgs.nixlore.dev>
References: <17949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17949#issuecomment-241959690
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One way to achieve this is via `make localmodconfig`. It normally reads module information from the build host, but you can also pass (edited) output from `lsmod` via the `LSMOD` make parameter. My own experience with this has been a little poor, however, but I'm unsure whether I was just using it incorrectly or it simply doesn't quite work as advertised.
