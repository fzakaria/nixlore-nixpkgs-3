From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden_rs: init at 1.8.0
Date: Tue, 23 Apr 2019 21:10:46 +0000
Message-ID: <55413.c485976145@nixpkgs.nixlore.dev>
In-Reply-To: <55413@nixpkgs.nixlore.dev>
References: <55413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55413#issuecomment-485976145
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not mandatory (I tested it just now, it works without it, but according to the documentation some features will no longer work properly), so I have chosen not to make it a separate option, since I do not see why this particular config option should be considered special compared to the others, some of which are just as important.

I still use the `apply` for setting `webVaultFolder`, since I do not like having a 22M dependency if its not being used, but I did simplify it according to your suggestions (e.g. removing the assertion).
