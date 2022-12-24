From: "emifloofy" <emifloofy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: accountsservice .face icons/avatars do not work out of the box on NixOS
Date: Sat, 24 Dec 2022 14:43:17 +0000
Message-ID: <73976.c1364540075@nixpkgs.nixlore.dev>
In-Reply-To: <73976@nixpkgs.nixlore.dev>
References: <73976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73976#issuecomment-1364540075
X-GitHub-Login: emifloofy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems like the easiest way to get user avatars running is by setting `users.users.<user>.homeMode` to `"755"`

also in case someone here wants to have declarative avatars then you can simply just use home manager and set `home.file.".face".source` to a path to an avatar and it should do the trick

it's a workaround, and it's certainly not optimal, but it works great and it's super easily reproducible!
