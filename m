From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud module: changing config doesn't propagate to the module
Date: Mon, 15 Apr 2019 20:09:49 +0000
Message-ID: <49783.c483399730@nixpkgs.nixlore.dev>
In-Reply-To: <49783@nixpkgs.nixlore.dev>
References: <49783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49783#issuecomment-483399730
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nice catch! This might indeed be possible

Well, for the record it was actually @Ekleog's idea :sweat_smile: 

> Config::writeData seems to write the merged configuration, and not just the overrides (and merging this with other config in the wrong order can lead to wonderfully weird to debug issues) ;-)

I guess so, all the stuff from `overrides.config.php` is also in my `config.php` at the moment. I'll probably have sufficient time next weekend to check if I can trigger such a case.

I can't promise that, but unless anybody beats me, I can hopefully prepare a fix for this :)
