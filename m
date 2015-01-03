From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] experimental/multiple-mysqld-instances
Date: Sat, 03 Jan 2015 14:48:18 +0000
Message-ID: <5542.c68597072@nixpkgs.nixlore.dev>
In-Reply-To: <5542@nixpkgs.nixlore.dev>
References: <5542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5542#issuecomment-68597072
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker much like this PR, except that instead of importing the module you have `services.mysql.instances.<name>`, so the name is taken from that. I don't have any implementation atm, I count on working on it in a week when I go back home. But should be a simple `config = mkMerge (map makeMysqlConfig services.mysql.instances)`, or such, where makeMysqlConfig is the current config for one mysql instance.
