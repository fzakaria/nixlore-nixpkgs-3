From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mongodb: Add authentication support
Date: Sun, 21 Jul 2019 20:11:20 +0000
Message-ID: <36421.c513583871@nixpkgs.nixlore.dev>
In-Reply-To: <36421@nixpkgs.nixlore.dev>
References: <36421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36421#issuecomment-513583871
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@phile314-fh Doesn't `mongodb` supports socket authentication? Having a root password option (even if just 'initial') is never desirable, especially if we could work around that problem by using socket authentication.

I know I'm a little bit late to the game here, seeing how this PR was merged 2 months ago, but it seems likely I'll have to start using `mongodb` in during the 19.09 release of NixOS. After reviewing the differences between the `mongodb` service in 19.03 and the service in master your PR seemed to make the code a fair bit more complex so I was hoping if it is possible we might simplify before 19.09. Thoughts on switching to socket authentication instead of prompting for passwords to store in a world readable location? Is it possible with `mongodb`?
