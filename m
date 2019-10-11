From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: start on tty7 possibly fixing reload switch
Date: Fri, 11 Oct 2019 15:34:04 +0000
Message-ID: <70357.c541113587@nixpkgs.nixlore.dev>
In-Reply-To: <70357@nixpkgs.nixlore.dev>
References: <70357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70357#issuecomment-541113587
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I'm able to reproduce session crashing by going from  a66adfcc5bf6d12af8ca6d74621dae4dc95e8027 to a66adfcc5bf6d12af8ca6d74621dae4dc95e8027 reliably (plain rebuild switch without any changes). With https://github.com/hedning/nixpkgs/commit/e84811df74f8f5afc49ca08871838cfb9c5772b8 plain rebuilds works, then going back to a66adfcc5bf6d12af8ca6d74621dae4dc95e8027 also works, and going from a66adfcc5bf6d12af8ca6d74621dae4dc95e8027 to https://github.com/hedning/nixpkgs/commit/e84811df74f8f5afc49ca08871838cfb9c5772b8 also works.

Now in #70954  @Ninlives seemed to get crashes with this fix so I'm not entirely sure what's up (I'm doing this with gdm/gnome-session 3.34.1 so that might be the difference) :/
