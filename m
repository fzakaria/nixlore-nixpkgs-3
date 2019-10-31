From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP]: PostgreSQL declarative databases
Date: Thu, 31 Oct 2019 13:52:34 +0000
Message-ID: <72365.c548385457@nixpkgs.nixlore.dev>
In-Reply-To: <72365@nixpkgs.nixlore.dev>
References: <72365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72365#issuecomment-548385457
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse Yeah, I was thinking something similar, since commenting out a piece of code or disabling a service could have potentially devastating effects. I also think we should do cleanup for services in general if we go through with this: with this, disabling a module using `ensureDatabases` will clean up the database, but not other state tied to the service. Also, disabling the `postgresql` module won't clean up any state.
