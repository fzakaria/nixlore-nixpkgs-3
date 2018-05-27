From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] DataDog Agent v6
Date: Sun, 27 May 2018 14:29:49 +0000
Message-ID: <40399.c392335091@nixpkgs.nixlore.dev>
In-Reply-To: <40399@nixpkgs.nixlore.dev>
References: <40399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40399#issuecomment-392335091
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @tazjin - I have added the python core integrations.

I have also decided to not make the dd-agent module work with both v5 and v6.
Instead, dd-agent will be for v5 and a new module datadog-agent will be for v6.
This allows us to make the configuration more extendable but not break the old dd-agent module API.

I have kept the v5 dd-agent temp files fix which @Mic92 pointed out.
