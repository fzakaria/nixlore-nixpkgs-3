From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc darwin broken on hydra
Date: Tue, 17 Jan 2017 00:54:27 +0000
Message-ID: <21936.c272994815@nixpkgs.nixlore.dev>
In-Reply-To: <21936@nixpkgs.nixlore.dev>
References: <21936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21936#issuecomment-272994815
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 There is a failed test, but it's hard to find in all that output (search for `write_close`). It's similar to two other failing tests that @the-kenny recently disabled to get things working on `darwin`, so I'm hoping he can add this one to the collection. It's something where macOS doesn't always release sockets as quickly as the test expects. Local builds will often work.
