From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] DataDog Agent v6
Date: Thu, 24 May 2018 09:26:21 +0000
Message-ID: <40399.c391649481@nixpkgs.nixlore.dev>
In-Reply-To: <40399@nixpkgs.nixlore.dev>
References: <40399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40399#issuecomment-391649481
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't tested this on an actual machine yet, but from a superficial look I think this is missing the inclusion of the [core integrations](https://github.com/DataDog/integrations-core). The agent's go rewrite only covers some of the core functionality, most checks are still run via Python.

If you look at the derivation output of the V5 `dd-agent` you'll notice that the files from the integrations repository are included there. Without them the V6 agent will be able to collect basic metrics, but fail on configurations that require the integrations to be present.

Datadog's upstream packages (for Debian & co) include these in the agent package and they also note that they're included in the documentation.

I've previously read through the upstream build process that they use to create the deb & RPM packages and it's ... complicated, to say the least. I'm not really familiar with the [Python ecosystem](https://xkcd.com/1987/) but if someone wants to take a look at this together, please ping me :)
