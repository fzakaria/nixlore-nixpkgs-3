From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: liquibase fails: NoClassDefFoundError
Date: Thu, 20 Dec 2018 11:11:05 +0000
Message-ID: <52561.c448960402@nixpkgs.nixlore.dev>
In-Reply-To: <52561@nixpkgs.nixlore.dev>
References: <52561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52561#issuecomment-448960402
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fixed in:

https://github.com/liquibase/liquibase/pull/842

So the next release should have this. Alternatives seem to be:

- Manually download the slf4j jar file and include it in the classpath
- Use an older version (3.5.* seems to work)
- Include the PR in the derivation. This would mean building liquibase from source.
- Keep it broken until it's released.

I'm a little baffled that nobody actually tried to execute liquibase apparently.

@NeQuissimus What do you suggest? I made a preliminiary PR that fixes the problem.
