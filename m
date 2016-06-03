From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: using okular as standalone application does not work
Date: Fri, 03 Jun 2016 13:56:15 +0000
Message-ID: <15955.c223585276@nixpkgs.nixlore.dev>
In-Reply-To: <15955@nixpkgs.nixlore.dev>
References: <15955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15955#issuecomment-223585276
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try next workaround (it works for my `kde4.okular`):

``` nix
environment.pathToLink = [ "/share" ];
environment.systemPackages = [ pkgs.shared_mime_info ];
```
