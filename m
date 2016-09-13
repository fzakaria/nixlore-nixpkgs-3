From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some icons (SVG?) are not displayed in Xfce in 16.09beta172
Date: Tue, 13 Sep 2016 21:11:35 +0000
Message-ID: <18536.c246825896@nixpkgs.nixlore.dev>
In-Reply-To: <18536@nixpkgs.nixlore.dev>
References: <18536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18536#issuecomment-246825896
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see the problem now. `gtk-update-icon-cache` is the key trigger. I've put it into the `.dev` output and that isn't installed by default, so the cache doesn't get (re)generated.
