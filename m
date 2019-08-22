From: "davidtwco" <davidtwco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: expose cc-wrapper script
Date: Thu, 22 Aug 2019 11:37:07 +0000
Message-ID: <65813.c523867651@nixpkgs.nixlore.dev>
In-Reply-To: <65813@nixpkgs.nixlore.dev>
References: <65813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65813#issuecomment-523867651
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR, as it is now, doesn't make `cc-wrapper` more flexible. It seems to cover only your specific case, and this functionality will have to be maintained in the future. My approach does not introduce any feature specific to your case, it just makes it more convenient to do overrides on the wrapper.

I agree that your suggestion would make `cc-wrapper` more flexible. I'd be happy to modify this PR to go that route.

> @davidtwco In your case you might not need the value of `targetPrefix`, it is an empty string unless you cross compile. Also you don't even need to override, you can put extra logic to the `extraBuildCommands` argument.

The only part of your suggestion I'm still struggling to understand is how I would access `cc-wrapper` if I put the extra logic into `extraBuildCommands`?
