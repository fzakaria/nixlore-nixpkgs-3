From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nginx is restarted instead of reloaded on configuration changes
Date: Mon, 20 Jun 2016 00:40:15 +0000
Message-ID: <15906.c227030335@nixpkgs.nixlore.dev>
In-Reply-To: <15906@nixpkgs.nixlore.dev>
References: <15906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15906#issuecomment-227030335
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think a pre-switch hook that could prevent a switch could be useful. However, it won't necessarily help for nginx, because if nginx -t is like httpd -t, it will barf on things like missing user accounts, which are created by the activation script...

Maybe a crazy idea, but perhaps activation could happen in separate stages, so as to ensure that the suggested pre-switch hooks have access to the referenced users and such. As long as every non-idempotent change is ordered after the checks (e.g. that would preclude postgres db updates and such), the activation can safely rollback automatically.
