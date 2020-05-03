From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wayfire: init at 0.6.0
Date: Sun, 03 May 2020 13:30:51 +0000
Message-ID: <86606.c623110740@nixpkgs.nixlore.dev>
In-Reply-To: <86606@nixpkgs.nixlore.dev>
References: <86606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86606#issuecomment-623110740
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’ve realised that wlc will need to be wrapped too, so I’d like to
> come up with some nice function that maybe gives you an attrset with
> wlc and wayfire packages, both wrapped with the right environment
> variables set.  The hard part is coming up with a name…

I've now done this:

Wayfire and WCM can both be built with a custom plugin set like so:

    with wayfireApplications.withPlugins (ps: with ps; [ wf-shell ]);
      [ wayfire wcm ]

The default wayfireApplications in Nixpkgs has just wf-shell available.
An unwrapped wayfireApplications is available as
wayfireApplications-unwrapped.
