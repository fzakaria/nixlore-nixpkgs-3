From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow specifying interface for default gateway
Date: Sun, 15 Jan 2017 20:00:19 +0000
Message-ID: <21875.c272719483@nixpkgs.nixlore.dev>
In-Reply-To: <21875@nixpkgs.nixlore.dev>
References: <21875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21875#issuecomment-272719483
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nice addition, I will note that the module system has a way to post-process options with the apply function of option definitions, but as the either type does not check for submodules, this could be a bit complicated.

`apply` won't work here because I want to save ability to merge multiple definitions; see my example (pointing that out because I haven't fully understood what you meant about `either`, sorry if I just repeated you)

> I have one concern about this coerceTo function, which is that the error messages can report errors to code that the user did not wrote, which would generate potentially confusing error messages. In which case I would agree that this would be a NixOS issue, if this happens.

You mean assertions to check that types are correct? Yeah, not sure what can we do about that other than carefully writing coercing functions...

I'll address other comments and add tests, thank you for the review!
