From: "cdyson37" <cdyson37@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Do Not Merge [yet]] Update jupyterlab
Date: Fri, 04 Oct 2019 14:28:58 +0000
Message-ID: <67423.c538420909@nixpkgs.nixlore.dev>
In-Reply-To: <67423@nixpkgs.nixlore.dev>
References: <67423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67423#issuecomment-538420909
X-GitHub-Login: cdyson37
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possibly stupid question: with jupyterlab as a standalone package, how does it "see" other Python modules? With `python37.withPackages (p: with p; [jupyterlab fancy_module])` I'd expect `fancy_module` to be available within the jupyterlab session. But if it's standalone presumably I need to tell it where to find a suitable kernel?

FWIW jsonschema is only really used in one place within jupyterlab_server as far as I can see, and is probably easily manually renamed with a bit of sed-magic; that might be the path of least resistance?
