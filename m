From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/sshd: disable openFirewall by default
Date: Tue, 10 Dec 2019 23:05:09 +0000
Message-ID: <75454.c564300036@nixpkgs.nixlore.dev>
In-Reply-To: <75454@nixpkgs.nixlore.dev>
References: <75454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75454#issuecomment-564300036
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm concerned about this because some NixOS systems may be unknowingly relying on the default setting (true) to open the SSH port on the firewall. Personally, I didn't even know this option existed.

What about removing the default setting altogether. Wouldn't that cause a **build-time** failure, forcing the system admin to explicitly set it to true or false?

In addition, given the change is not backwards compatible, I think it should be documented in the release notes.
