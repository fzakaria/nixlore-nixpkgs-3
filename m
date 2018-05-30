From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fail2ban is not creating the iptables firewall chains
Date: Wed, 30 May 2018 23:09:54 +0000
Message-ID: <41246.c393348456@nixpkgs.nixlore.dev>
In-Reply-To: <41246@nixpkgs.nixlore.dev>
References: <41246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41246#issuecomment-393348456
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's what I've learned. Unlike older versions of `fail2ban` which created the chains on startup, modern `fail2ban` it creates the chains on-demand. Right now I have the full path to `iptables` in the config, but once the SSH ban lifts and I can get back into my VM I'll try locking myself out again without the full path.

While the ssh filter is working quite well the nginx rate-limiting filter is not.
