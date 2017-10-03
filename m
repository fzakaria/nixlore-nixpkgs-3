From: "ivan-m" <ivan-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide more assistance for users to find SSL certificates (the "unable to get local issuer certificate" problem)
Date: Tue, 03 Oct 2017 04:05:58 +0000
Message-ID: <3382.c333733089@nixpkgs.nixlore.dev>
In-Reply-To: <3382@nixpkgs.nixlore.dev>
References: <3382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3382#issuecomment-333733089
X-GitHub-Login: ivan-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this is related, but I have the case of an internally hosted Git server where I get this same error when using git/curl, but `openssl s_client -connect domain.com:443` is successful; specifying `~/.nix-profile/etc/ssl/certs/ca-bundle.crt` doesn't make a difference.

(The `openssl` call reveals that the certificate is signed by Go Daddy, which is indeed present in `ca-bundle.crt`.  Using the macOS curl works.)
