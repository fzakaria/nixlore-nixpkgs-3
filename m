From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piwik & piwik service: init at 3.0.4
Date: Mon, 19 Jun 2017 10:47:31 +0000
Message-ID: <26073.c309404965@nixpkgs.nixlore.dev>
In-Reply-To: <26073@nixpkgs.nixlore.dev>
References: <26073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26073#issuecomment-309404965
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alphor yes, an MTA would be enough, it just needs to provide the `sendmail` command somehow. Does not even need to work and be able to send mails to the outer world, as it'll most likely fail instantly on invoking `sendmail`. For postfix and nullmailer (did not look at any other MTAs for NixOS so far), just enabling them without any further configuration is enough. (For real operation, at least the fully-qualified domain name needs to be provided if it's not already in your hostname)
