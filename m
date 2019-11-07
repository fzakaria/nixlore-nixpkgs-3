From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ntopng: 2.0 -> 3.8
Date: Thu, 07 Nov 2019 15:54:55 +0000
Message-ID: <72862.c551140711@nixpkgs.nixlore.dev>
In-Reply-To: <72862@nixpkgs.nixlore.dev>
References: <72862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72862#issuecomment-551140711
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, one more thing that needs to change is that the new daemon requires one to change the password. The default user/password is accepted, but you have to give a new one. Which does not work currently, since it probably cannot store the password anywhere...

Actually, password hashes are stored in the Redis store. But somehow changing the password via the web interface does not work. I could only trick it by setting the password and the `ntopng.admin_password_changed` keys manually with redis-cli.

That way, I could see the main interface, but only for a few seconds - then I was redirected to the login page again. It worked OK in a private tab. Seems we need this patch https://github.com/ntop/ntopng/commit/07702712187347ef448a14647d051c223755b4cd
