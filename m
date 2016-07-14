From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ddclient with ssl = true fails to connect
Date: Thu, 14 Jul 2016 21:13:47 +0000
Message-ID: <16914.c232794284@nixpkgs.nixlore.dev>
In-Reply-To: <16914@nixpkgs.nixlore.dev>
References: <16914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16914#issuecomment-232794284
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@butterflya, I used to have this exact problem and managed to resolve it by fixing the `IO::Socket::SSL` Perl module to use the `/etc/ssl/certs/ca-certificates.crt` path for the SSL certificates (in the commit that @layus correctly identified above).

This change went in to the 16.03 branch on June 17 so perhaps you haven't updated your 16.03 installation for a while?
