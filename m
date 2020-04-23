From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme/lego causes account rate limits
Date: Thu, 23 Apr 2020 22:29:28 +0000
Message-ID: <85861.c618704542@nixpkgs.nixlore.dev>
In-Reply-To: <85861@nixpkgs.nixlore.dev>
References: <85861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85861#issuecomment-618704542
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp I know you edited your message but I just wanted to confirm that yeah, it used to be one account per _certificate_, or in other words it was 1:1 between `security.acme.certs.<name>` and accounts. Now it is 1:1 with email addresses as observed above.

It's also worth pointing out that the `security.acme.server` is taken into consideration by lego too, so changing that will cause new accounts to be created too. This comes into play if you are swapping between staging and prod LE servers.
