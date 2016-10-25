From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Fetch one of
Date: Tue, 25 Oct 2016 11:57:46 +0000
Message-ID: <19582.c256014849@nixpkgs.nixlore.dev>
In-Reply-To: <19582@nixpkgs.nixlore.dev>
References: <19582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19582#issuecomment-256014849
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My concern with wanting to split out "the fetcher" from the build stuff is that often they're fairly entangled and can't be updated independently of one another. A patch that applied to one version might not apply after the version gets updated, and a e.g., a workaround configure flag might be needed after updating. So in some sense, I don't see the part of a package expression fetching sources to be a fundamentally different _flavor of thing_ than the rest of the package build expression. Splitting them out so a machine can update one without updating the other feels like it'll lead to weirdness. But I'll come around later in this comment 😄  

I also don't really grok why NixON is a desirable format for things. In most of my projects I've moved away from JSON towards things like Nix and Jsonnet precisely because I wanted function calls, and I think more and more people are realizing that a good model for configuration is to have some facilities for abstraction built into the language. I think Nix is miles ahead of the competition here, and it seems weird to me to arbitrarily cut out function calls and then simulate them poorly in a JSON-with-a-different-syntax. Do you have some writing on why that's desirable over pure JSON or straight Nix?

If your goal is to enable something like monitor.nixos.org to better update packages for us (and to run tentative builds with updates), I think that's a worthy one, but if we're defining NixON ourselves I'd probably just leave function calls in the spec, then write some manipulation functionality for Nix source files, and possibly use `scopedImport` to import NixON files with the fetchers already in scope. The big reason for splitting hashes out into a separate file as I understand it is that the file can be "managed by machine" without messing up formatting/comments/idiosyncrasies a human injected in the original package expression, right?

Sorry if I come across as overly negative but after a few years working with Ansible and CloudFormation and other horrible approximations of programing languages constrained to a JSON syntax, I have a negative reaction to the notion spreading.
