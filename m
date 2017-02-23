From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Confusing appearance of postgresql on brand new system with only httpd running
Date: Thu, 23 Feb 2017 20:06:32 +0000
Message-ID: <23120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23120
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I set up a brand new NixOS system with nothing but `services.httpd.enable = true`. After switching to the new configuration, I ran `systemctl -a` and was surprised to find `postgresql.service` in there in a `not-found` and `dead` state.

I poked around and it turns out that our `apache-httpd` module refers to `postgresql.service` in its `After` section: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-servers/apache-httpd/default.nix#L689

It sort of makes sense, because presumably you want your webserver to spin up after your database, but it feels kinda icky to give completely unrelated (in principle) services dependencies on one another, especially when some of them might not even be on your system. I suppose we could make that entry conditional on `services.postgresql.enable`, but I'm not sure what the pros and cons of that are.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23120
