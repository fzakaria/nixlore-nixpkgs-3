From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: okular cannot open PDF files outside of KDE
Date: Mon, 25 Jul 2016 12:26:00 +0000
Message-ID: <14390.c234938888@nixpkgs.nixlore.dev>
In-Reply-To: <14390@nixpkgs.nixlore.dev>
References: <14390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14390#issuecomment-234938888
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding this to the NixOS configuration should workaround the issue:

``` nix
{
  environment.systemPackages = [ pkgs.shared_mime_info ];
  environment.pathsToLink = [ "/share" ];
}
```
