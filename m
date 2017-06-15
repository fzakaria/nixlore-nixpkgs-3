From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg agent module: Added extra and browser sockets to GnuPG agent, and added dirmngr, also made SSH support false by default due to programs.ssh.startAgent defaulting to true
Date: Thu, 15 Jun 2017 16:57:04 +0000
Message-ID: <26295.c308802505@nixpkgs.nixlore.dev>
In-Reply-To: <26295@nixpkgs.nixlore.dev>
References: <26295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26295#issuecomment-308802505
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Its probably better had ssh agent been disabled by default too. But now we
try to be backwards compatible.

Thanks for accepting!

On 15 Jun 2017 23:14, "Franz Pletz" <notifications@github.com> wrote:

*@fpletz* approved this pull request.

Thanks for the reminder and these additions. LGTM! 👍

My reasoning behind the ssh support was that if you enable the gpg-agent,
you might not want to run two separate agents for gpg and ssh. So if an
user enables the gpg-agent, it would get the informed by the error that
there is a choice between ssh-agent and gpg-agent as an ssh agent (which is
not obviously exposed in the module system).

But defaulting to false is also fine by me. I wonder, though, if we should
disable ssh-agent by default too.

—
You are receiving this because you authored the thread.
Reply to this email directly, view it on GitHub
<https://github.com/NixOS/nixpkgs/pull/26295#pullrequestreview-44293002>,
or mute the thread
<https://github.com/notifications/unsubscribe-auth/AAnHHXROBnMNubwUvRglqSfB1mgBvo2Iks5sES5AgaJpZM4NskLg>
.
