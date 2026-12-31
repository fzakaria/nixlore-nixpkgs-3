From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quodlibet: skip the python metadata check for the variant pnames
Date: Thu, 31 Dec 2026 14:04:35 +0000
Message-ID: <609177.r6574802804@nixpkgs.nixlore.dev>
In-Reply-To: <609177@nixpkgs.nixlore.dev>
References: <609177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609177#pullrequestreview-6574802804
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think there are several ways to fix this; I'd personally prefer just dropping the "tag" parameter and having all the variants be built with a pname of "quodlibet", or enhancing `pythonMetadataCheckPhase` to allow setting the name explicitly and only having the pname as a default, but I'm fine with this as a smaller and less disruptive change.

I've made a couple of non-blocking suggestions below; the key thing that's stopping me merging this now is you haven't confirmed that you're complying with the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).
