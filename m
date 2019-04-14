From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud module: changing config doesn't propagate to the module
Date: Sun, 14 Apr 2019 01:37:10 +0000
Message-ID: <49783.c482910506@nixpkgs.nixlore.dev>
In-Reply-To: <49783@nixpkgs.nixlore.dev>
References: <49783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49783#issuecomment-482910506
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that the log statement is the minimum we can do, and would at least give a hint about the way in which things are broken.

Now, I guess the reason we're kind of disagreeing on the path forward is that you're much more hopeful than me that nextcloud will ever fix its stuff -- I'm assuming it'll get fixed in years at best (and even then…) -- and if it's in years then I'd much rather live with `initialConfig` for years then spend a year deprecating it by making it conflict with new `config` options than try to live with `config` from now on and have users fail to understand what is going on.

Now urhm, I'm investigating the module a bit deeper, and… is there any reason we can't put the database configuration etc. in `override.config.php`? We could then refresh `override.config.php` on each activation, and it should be enough? If we have a way to couple it with something that automatically runs `install` iff the database is not ready yet then the setup would actually be… almost perfect?
