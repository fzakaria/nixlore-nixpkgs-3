From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Datadog: package update + module refactoring
Date: Sat, 03 Jun 2017 18:41:03 +0000
Message-ID: <26350.c305993700@nixpkgs.nixlore.dev>
In-Reply-To: <26350@nixpkgs.nixlore.dev>
References: <26350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26350#issuecomment-305993700
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, all the changes I wanted to make are done and in this PR I think. The main difference is that we now use the blessed way to run datadog, i.e. through `supervisor`. This means datadog itself takes care of starting stuff, we just tell it what to run and start the supervisor. I also added datadog-trace-agent which allows people to make use of application tracing on their hosts.

I have again ported the API compatibility patch on top in case we want to support that still. Please let me know what you think of the changes in general and whether we're keen on keeping the old API layer.
