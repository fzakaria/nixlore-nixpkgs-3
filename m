From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] nixos/network-interfaces: Assert that bridges can get an address via DHCP
Date: Thu, 02 Jul 2020 22:20:45 +0000
Message-ID: <84221.c653243233@nixpkgs.nixlore.dev>
In-Reply-To: <84221@nixpkgs.nixlore.dev>
References: <84221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84221#issuecomment-653243233
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Extremely late)

I am sure the change is required, and good in the end, but it was **extremely confusing** to me. I'm not a networking person. I hate networking, the further away I can be from networking the better I am.

So to my surprise I have this thick assertion failing and telling me I should change a value to something I haven't set, and pick my interfaces where I want this to happen manually?

The error message was far from being easy to action upon, and I had to find the commit, read the PR to get a better understanding of what to do.

This scares me a bit about being locked out of my machine. The default, setting DHCP for all interfaces, is much more comforting for someone that does not grok at all networking options. Considering the mentions of "deprecating `useDHCP`", what does it mean?

Is there no way to get the default implicit behaviour of dhcpcd for *interfaces*, while requiring bridges and other *"not-interfaces"* to be configured?
