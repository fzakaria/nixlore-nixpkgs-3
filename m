From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: init at 1.14.2
Date: Wed, 28 Dec 2016 13:48:28 +0000
Message-ID: <21150.c269479313@nixpkgs.nixlore.dev>
In-Reply-To: <21150@nixpkgs.nixlore.dev>
References: <21150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21150#issuecomment-269479313
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg You are correct, dependent libraries do taint address spaces, as was also mentioned in the mailing list discussion. That's the main disadvantage of using `/run/nss-modules` IMO -- certainly NSCD would be better if it can learn to handle all the databases.
