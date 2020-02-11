From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnomeExtensions.gsconnect build error on master
Date: Tue, 11 Feb 2020 15:56:32 +0000
Message-ID: <79806.c584705715@nixpkgs.nixlore.dev>
In-Reply-To: <79806@nixpkgs.nixlore.dev>
References: <79806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79806#issuecomment-584705715
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, noticed this today. Fairly certain this is the reason: https://github.com/NixOS/nixpkgs/pull/78120, which caused gsconnect to pick up a path from dbus pkgconfig. I'll make a PR.
