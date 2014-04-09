From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Implement `systemd.services.<name>.createDirs`
Date: Wed, 09 Apr 2014 21:25:00 +0000
Message-ID: <2189.c40018420@nixpkgs.nixlore.dev>
In-Reply-To: <2189@nixpkgs.nixlore.dev>
References: <2189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2189#issuecomment-40018420
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really like your second idea, i would also like to get more opinions, so
i could make a best possible solution.
On Apr 9, 2014 10:12 PM, "Mathijs Kwik" notifications@github.com wrote:

> Jaka Hudoklin notifications@github.com writes:
> 
> > - Use activation scripts to create directories
> > - ... ?
> 
> Activation scripts are run on every boot and on switch-to-profile.
> They are concatenated and run sequentially before any systemd
> initialization takes place.
> Compared to using any systemd solution, this is a disadvantage, because
> systemd will run everything in parallel and not hold off stuff that does
> not need any dirs. But I too like the simplicity of activation scripts.
> 
> some ideas:
> - turn activation scripts into a run-only-once solution.
>   Basically the script should write some version/hash marker to
>   /etc/.activation when it finishes. The first line of the script checks
>   this marker and exits instantly if it's still current.
> - turn the activation scripts into 1 big run-as-root systemd service and
>   have modules that expect directories to be created depend on it.
>   This at least allows systemd to initialize other stuff concurrently
>   while setting up directories for units that need it.
> - use a clever combination of
>   ConditionPathIsDirectory, OnFailure, Before & Requires
>   see systemd.unit(5) :
> 
> some-daemon.service
> [Unit]
> ConditionPathIsDirectory=/var/some-daemon
> OnFailure=some-daemon-setup.service
> [Service]
> User=some-daemon-user
> ExecStart=...
> 
> some-daemon-setup.service (runs as root by default)
> [Unit]
> Before=some-daemon.service
> Requires=some-daemon.service
> [Service]
> Type=oneshot
> ExecStart=/path/to/setup/script
> 
> setup-script should then create the directories or perform other tasks.
> The Before+Require combo should do the trick of restarting some-daemon
> afterwards. It's very important that the script exits with non-zero exit
> status if /var/some-daemon already exists. Otherwise you might end up in
> a loop, because the setup script will run if the daemon fails. The
> daemon fails if its directory is not there, but there might be other
> (unexpected) reasons for failure as well. As the setup script/unit is
> only capable of fixing the directory-related failure, we don't want the
> daemon to restart on other failures. Exiting non-zero will cancel the
> daemon restart because the Before= precondition hasn't been met.
> 
> I haven't tested any of this, but it won't be far off. The main
> advantage over any other solution is that it will only run once, if the
> precondition (directory) isn't there and it will use systemd's very
> efficient built-in functionality to check this, which is way cheaper
> than running any shell script.
> 
> > I would also need some help implementing this. I think this option is
> > very much needed.
> > 
> > ---
> > 
> > Reply to this email directly or view it on GitHub:
> > https://github.com/NixOS/nixpkgs/issues/2189
> 
> ## 
> 
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/issues/2189#issuecomment-40010811
> .
