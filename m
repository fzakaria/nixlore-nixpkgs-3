From: "1pakch" <1pakch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: mysql ensureUsers should allow hostname
Date: Wed, 15 Nov 2017 08:44:14 +0000
Message-ID: <31592.c344524157@nixpkgs.nixlore.dev>
In-Reply-To: <31592@nixpkgs.nixlore.dev>
References: <31592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31592#issuecomment-344524157
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please check the description of `ensureUsers` option. Assume there is a Unix user `tom` on the system. If one adds `tom` to `ensureUsers` he will be able to use MySQL without password. This works because MySQL can ask the system whether the user who presents himself as `tom` is actually logged in in the system as `tom`.

This scheme won’t work for users accessing MySQL via network from other computers. Anyone could connect claiming to be `jim@otherhost` and this information alone is not enough to grant access. So remote users typically authenticate using passwords, ssh keys and so on.

That being said, certainly one can extend `ensure users` to allow for remote users. For each user one would need to specify the authentication mechanism (which is always set to `unix_socket` in the current implementation).

Hope this helps.
