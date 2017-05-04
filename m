From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fish: fix environment clobbering and improve initialization
Date: Thu, 04 May 2017 00:36:34 +0000
Message-ID: <24314.c299072845@nixpkgs.nixlore.dev>
In-Reply-To: <24314@nixpkgs.nixlore.dev>
References: <24314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24314#issuecomment-299072845
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've cleaned thing up a little. Please let me know what you think.

I followed the suggestion of @jgillich with using `status --is-login` to determine whether to update the environment, but not for the actual NixOS shell configuration. This is just to keep parity with the way configuration for other shells is handled on NixOS. This means that if you run a login shell from within an interactive shell, it will not source the interactive shell configuration over again, but just the login shell configuration, and so on.
