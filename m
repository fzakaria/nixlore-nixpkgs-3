From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Multiple buildkite agent support
Date: Tue, 21 Jan 2020 13:44:58 +0000
Message-ID: <68378.c576688178@nixpkgs.nixlore.dev>
In-Reply-To: <68378@nixpkgs.nixlore.dev>
References: <68378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68378#issuecomment-576688178
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, this was misunderstanding - I appreciate all the work done here, and PRed most things, it's only that I personally can't pursue the "multiple agents" feature itself. I'd be happy to review a PR by somebody else introducing it :+1: 


Some notes:

As written in https://github.com/NixOS/nixpkgs/pull/78160, handling multiple users and managing secrets is somewhat hard (also see https://github.com/NixOS/rfcs/pull/59).

On top of that, it'd be nice if the service could take use of `DynamicUser=true` and `StateDirectory=buildkite-agent-${n}` (+RuntimeDirectory for configuration file creation).

The current usage of `dataDir` might prohibit this, but if we break API for the multiple buildkite agent feature anyways, we could remove that option too.
