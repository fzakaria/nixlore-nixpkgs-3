From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/davmail: init
Date: Tue, 05 Mar 2019 12:17:51 +0000
Message-ID: <52096.c469659217@nixpkgs.nixlore.dev>
In-Reply-To: <52096@nixpkgs.nixlore.dev>
References: <52096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52096#issuecomment-469659217
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @aanderse But then you have the problems of: You can't detect when the user tries to override logFilePath in extraConfig, it will just be ignored or so.

To quote: https://github.com/NixOS/nixpkgs/pull/56423#discussion_r262249240

> Does this need to be configurable? I don't think there's any need for it. Same for logDir tbh.

In regards to my experience with NixOS - at first I thought all the many configuration options in the module system was great. I've recently come to agree with the opinions of others that many of the options (such as stateDir, logDir, user, group, etc...) serve no real purpose or provide no value (and yes, at a cost). Debian doesn't offer any choice here and it has worked out great for them... why should we?

This "replace all options with a config option set" is definitely a larger discussion that needs to happen. You have some great points. I'd like to hear from more people like you (ie. those much smarter than myself :smiley: ) on both sides of the discussion and hopefully get some sort of consensus. Have you started an RFC by chance?

As far as this PR goes... I'd really hate to see this PR get merged with the original configFile option because the beauty of the module system is that things generally "just work" with a minimal amount of configuration from the sysadmin. The configFile forces me to pkgs.writeText a bunch of stuff which is a big :-1:, where the config option you suggested provides the bonus of "just works".

@Infinisil thanks for all the hard work you put in, and I appreciate you trying to show us a better way.
