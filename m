From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling dconf doesn't create /etc/dconf/db
Date: Wed, 22 Apr 2020 22:25:35 +0000
Message-ID: <85546.c618072069@nixpkgs.nixlore.dev>
In-Reply-To: <85546@nixpkgs.nixlore.dev>
References: <85546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85546#issuecomment-618072069
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Programs running as the main user will use a db in the home directory, not the system one (`~/.config/dconf/user`). Are you seeing a service fail to commit changes? In that case the service might need a `dconf` profile ala. `ibus` and `gdm`.
