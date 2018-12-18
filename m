From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aws-google-auth: U2F login unavailable
Date: Tue, 18 Dec 2018 11:40:41 +0000
Message-ID: <52471.c448192385@nixpkgs.nixlore.dev>
In-Reply-To: <52471@nixpkgs.nixlore.dev>
References: <52471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52471#issuecomment-448192385
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you need to override the `withU2F` argument
```
pkgs.aws-google-auth.override { withU2F = true; }
```
