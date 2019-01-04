From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add automatic generation of library function documentation
Date: Fri, 04 Jan 2019 11:54:39 +0000
Message-ID: <53055.c451424715@nixpkgs.nixlore.dev>
In-Reply-To: <53055@nixpkgs.nixlore.dev>
References: <53055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53055#issuecomment-451424715
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we need to update the docstrings in attrsets a bit with the info that's currently in the xml, and then we can have that one generated as well.

Currently there is a little blocker for that, `nixdoc` does not yet support multiple examples in the markup and we haven't been able to agree on any format to use for it so far. I have a suggestion for how it could work [in this issue](https://github.com/tazjin/nixdoc/issues/6), but it's not implemented yet.

As an alternative we have the override feature, where XML blobs can be dropped in to replace the documentation for a specific function - however, I can't figure out the syntax for multiple root-level elements in an override anymore. I'm sure this is something I tested with @grahamc at NixCon, so it does work - somehow. Going to have to dive into DocBook docs a little bit.
