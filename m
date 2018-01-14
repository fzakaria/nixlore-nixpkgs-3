From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [WIP] Home Assistant
Date: Sun, 14 Jan 2018 19:13:39 +0000
Message-ID: <33675.c357534287@nixpkgs.nixlore.dev>
In-Reply-To: <33675@nixpkgs.nixlore.dev>
References: <33675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33675#issuecomment-357534287
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, of course we shouldn't package all dependencies.
I think that anyone wanting to use home-assistant should just package all modules they need for their use case. This way, the maintance effort will also be distributed across multiple maintainers.
And then, one can specify those using an argument called `extraBuildInputs`, which can be set using `home-assistant.override { extraBuildInputs = [ ... ]; }` or an equivalent option of the NixOS module.
Do you think that's a feasible approach, @FRidh?
