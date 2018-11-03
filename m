From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lumo: init at 1.9.0-alpha
Date: Sat, 03 Nov 2018 12:57:25 +0000
Message-ID: <44076.c435585917@nixpkgs.nixlore.dev>
In-Reply-To: <44076@nixpkgs.nixlore.dev>
References: <44076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44076#issuecomment-435585917
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yegortimoshenko 

Sorry for the delay, I looked at this syntax error and it seems to be in the package itself

https://github.com/anmonteiro/lumo/blob/1.9.0-alpha/scripts/bundle.js#L76-L84

there's a comma after the array.push call, which shouldn't be there, but I'm surprised that js forgiveness isn't so forgiving on your computer. Are you using node11? Should I fix this with sed?
