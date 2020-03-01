From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: HomeAssistant fails to start if using dependencies
Date: Sun, 01 Mar 2020 09:33:06 +0000
Message-ID: <81222.c593075453@nixpkgs.nixlore.dev>
In-Reply-To: <81222@nixpkgs.nixlore.dev>
References: <81222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81222#issuecomment-593075453
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some components don't need any extra dependencies, so it arguably makes sense to keep them listed so that they work "for free".

Yes, it's a bit unfortunate that the default install doesn't work, particularly how if no config is specified _all_ the default components will fail (since nixos doesn't know which components are enabled by the config auto-generator). I'm unsure how to solve this problem nicely though.
