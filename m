From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: write our hostname to /etc/hosts
Date: Sat, 17 Sep 2016 19:07:24 +0000
Message-ID: <18183.c247798299@nixpkgs.nixlore.dev>
In-Reply-To: <18183@nixpkgs.nixlore.dev>
References: <18183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18183#issuecomment-247798299
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. I can confirm that glibc cannot find the required nss module.

Just an idea: Cannot every glibc derivation have their own writable directory inside `/run/nss-modules`. Every nss module would depend on a glibc version and write to this specific path. This way different versions would not interfere.
