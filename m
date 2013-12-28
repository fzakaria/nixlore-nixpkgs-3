From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add kippo SSH honeypot service.
Date: Sat, 28 Dec 2013 21:42:28 +0000
Message-ID: <1407.c31305586@nixpkgs.nixlore.dev>
In-Reply-To: <1407@nixpkgs.nixlore.dev>
References: <1407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1407#issuecomment-31305586
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could patch kippo upstream(environment variables) in a way that it
would be nix friendly instead that you replace everything in nixos module.
Then you could also use buildPythonPackage
On Dec 25, 2013 9:31 PM, "tomberek" notifications@github.com wrote:

> Thanks for the feedback.
>
> @Moritz: --replaces merged into one call.
>
> @Bjorn; the difficulty in splitting the packages is that the kippo source
> hard codes the location of the config file, so I can't just write a config
> file to the store and then select it via a command line option for the
> service. I agree it would be better, but it would take some rewriting of
> kippo source rather than some substitutions.
>
> To be honest, i have no idea what happens when the firewall is disabled. I
> presume this would still work.
>
> Whitespace: I'm using two spaces for Nix indenting and 4 for shell. I tend
> to like to pull the shell code to the left margin to give more room and
> prevent any potential "whitespace" errors. I added spaces around '='s.
>
> Re:iptables: I didn't want to put that configuration into the expression
> because I want the user to have explicit control over that. I don't want
> any forwarding to be enabled without the user knowing all about it.
>
> Let me know if there's anything else!
>
> -Tom
>
> On Wed, Dec 25, 2013 at 1:33 PM, Bjørn Forsman notifications@github.comwrote:
>
> > @the-kenny https://github.com/the-kenny: Oh, you're right! It's just
> > an
> > example. My bad.
> >
> > —
> > Reply to this email directly or view it on GitHub<
> > https://github.com/NixOS/nixpkgs/pull/1407#issuecomment-31203372>
> > .
>
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/1407#issuecomment-31204878
> .
