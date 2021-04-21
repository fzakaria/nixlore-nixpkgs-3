From: "schlichtanders" <schlichtanders@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE wallet crashes on start (plasma5)
Date: Wed, 21 Apr 2021 07:23:06 +0000
Message-ID: <77290.c823839687@nixpkgs.nixlore.dev>
In-Reply-To: <77290@nixpkgs.nixlore.dev>
References: <77290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77290#issuecomment-823839687
X-GitHub-Login: schlichtanders
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have solved my issue which finally was something totally different, but may still help others who run into the same:
I setup my user with initialpassword and then changed the user password with `passwd` utility, 
and it seems that because of this my kwallet's password was still set to the initial password (it took me very long to figure this out :D) and wasn't changed to the new password.

After entering kwallet's password correctly (I was truly surprised that there was a correct password), I could change it to my new password and everything worked, including auto-log-in at startup time.

Maybe there should be a warning with the option initialpassword mentioning this rather critical side-effect of initializing the kwallet (and maybe other things as well).
Hope it helps some.
