From: "outergod" <outergod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: init at 1.14.2
Date: Fri, 16 Dec 2016 15:59:35 +0000
Message-ID: <21150.c267626324@nixpkgs.nixlore.dev>
In-Reply-To: <21150@nixpkgs.nixlore.dev>
References: <21150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21150#issuecomment-267626324
X-GitHub-Login: outergod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @dezgeg, for some reason, it works without setting that, for me.  
But you were right about another thing: If nscd is configured to not cache users and groups, it actually won't even try to query SSSD for them. This is a little bit annoying as it means we have to create bogus caching on and eat SSSD's bootup error message, unless we patch it. *sigh*
