From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Proposal: Engineering a Common "Plugin" Infrastructure
Date: Tue, 25 Jun 2019 15:14:58 +0000
Message-ID: <59344.c505490625@nixpkgs.nixlore.dev>
In-Reply-To: <59344@nixpkgs.nixlore.dev>
References: <59344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59344#issuecomment-505490625
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Where can I find the moodle stuff?

From the perspective of my WIP rootedoverlay stuff:
Not sure which of the two you're trying to point out here? - I'm assuming the latter:
- From a packaging standpoint personally I'd just shove everything in a top level plugins directory, and the top level plugin list can handle exposing things to the user
- From the standpoint of "applying" plugins, I think this would still fit into a supplying a custom `Root -> Plugin -> Root` function, such that this function can handle a plugin that specifies it's installation details.

Does that sound reasonable?
Edit: rewording
