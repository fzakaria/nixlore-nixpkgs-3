From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] matrix-appservice-irc: init at 0.12.0
Date: Sat, 08 Jun 2019 21:32:13 +0000
Message-ID: <62864.c500165926@nixpkgs.nixlore.dev>
In-Reply-To: <62864@nixpkgs.nixlore.dev>
References: <62864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62864#issuecomment-500165926
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 wrote:
> Regarding the implementation: I wonder if we want to generalize the code here as well. We currently have with this one at least four pending PRs for Matrix Bridges and all of them work pretty similar: #60151, #59211 and #62744. But this is probably out of scope and should be done in a different PR as soon as some of those are merged.

I don't think that we would gain much from factorising those modules.
There's not much in common between all of those, all the bridges having their particularities, being written in different languages, requiring some particular `preStart` step for some, having different default configuration keys to merge, environment fixes, etc. Adding a layer here might add more complexity and hurt flexibility instead.

That said, I think that we should find a way to decouple those application services from the Matrix homeserver implementation, as new official and third party homeservers may arrive sooner or later (Dendrite, Ruma, Construct to name a few).
We could define a global registry attribute to replace `services.matrix-synapse.app_service_config_files` and make the Synapse module pull the registration files from it. This would have the downside of only allowing one homeserver on a system though.
We also need to make sure that it's possible to override the homeserver service defined in `systemd.*appservice*.{wants,after}` in each module.

> On a side note: In case you want to package the Slack integration for Matrix as well, you might want to have a look at the following stuff I've started a while ago:
> 
>     * https://github.com/Ma27/nixpkgs/tree/package-matrix-appservice-slack (got bitten by [matrix-org/matrix-appservice-slack#125](https://github.com/matrix-org/matrix-appservice-slack/issues/125))
> 
>     * [Ma27@0b824af](https://github.com/Ma27/nixpkgs/commit/0b824affc1c73b46d74314b72664bdc06d7ccb0a) (could receive message, but was unable to send them. I didn't figure out why until now).

The Slack appservice seemed completely broken last time I've tried.
I'll see what I can do, but since I've moved my company away from Slack it's not on my priority list anymore.
