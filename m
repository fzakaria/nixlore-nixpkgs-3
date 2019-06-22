From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Proposal: Engineering a Common "Plugin" Infrastructure
Date: Sat, 22 Jun 2019 20:47:43 +0000
Message-ID: <59344.c504697258@nixpkgs.nixlore.dev>
In-Reply-To: <59344@nixpkgs.nixlore.dev>
References: <59344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59344#issuecomment-504697258
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a new data point I found that `moodle` plugins are scattered all throughout the directory structure of the package. Typically plugins for an application should go under 1 or maybe 2 different directories (say `plugins/` and/or `themes/`, for example), but with `moodle` they go all over the place, depending on what type of plugin you're looking at.

For example plugins classified as `Enrollment plugins` go under `enrol/`, while those classified as `Blocks` go under `blocks/`, etc... At this time it appears `moodle` supports upwards to 50 different types of plugins, each with a different folder to be installed under.
