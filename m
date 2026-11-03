From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] bash: disable CoreFoundation in bundled gettext on darwin
Date: Tue, 03 Nov 2026 18:18:57 +0000
Message-ID: <565511.c6611975588@nixpkgs.nixlore.dev>
In-Reply-To: <565511@nixpkgs.nixlore.dev>
References: <565511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565511#issuecomment-6611975588
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261103181857.EJtmZcKy6lp2TUdx4-zKU8jvGdkIDHloVRC62pwyuPQ@z>

I think the real fix should go to bash and gettext upstream. One way would be that gettext caches LC_MESSAGES before fork, to make sure it does not need to call CoreFoundation between fork and exec. (It already caches other LC_ variables)
